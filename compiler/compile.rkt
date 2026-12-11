#lang typed/racket
(provide prog->assembly)
(require "ast.rkt")
(require "types.rkt")
(require "bpu86.rkt")

;; compile time env
;; each entry is one stack slot, top of stack first.
(define-type CEnv (Listof (U String Boolean)))

;; returns the offset of id from the stack pointer (r2)
(define (lookup [id : String] [cenv : CEnv]) : Integer
    (match cenv
        ['()            (error "Undefined variable:" id)]
        [(cons h t)     (if (equal? h id)
                            0
                            (+ 1 (lookup id t)))]))

(define (stack-load [id : String] [cenv : CEnv] [dst : Reg]) : (Listof Instr)
    (stack-access Lod id cenv dst))

(define (stack-store [id : String] [cenv : CEnv] [src : Reg]) : (Listof Instr)
    (stack-access Str id cenv src))

(define (stack-access [op : (-> Reg Reg Integer Instr)] [id : String] [cenv : CEnv] [r : Reg]) : (Listof Instr)
    (let ((off (- (lookup id cenv) stack-bias)))
        (if (<= off 7)
            (list (op 'r2 r off))
            (list (Mov 'r2 'r10)
                  (Adi 'r10 off)
                  (op 'r10 r 0)))))

;; I/O store/load
(define io-base 248)
(define (IO-Store [reg : Reg] [n : Integer]) : Instr
    (let ((off (- n io-base)))
        (if (<= -8 off 7)
            (Str 'r9 reg off)
            (error "I/O address out of range for IO-Store:" n))))

(define (IO-Load [reg : Reg] [n : Integer]) : Instr
    (let ((off (- n io-base)))
        (if (<= -8 off 7)
            (Lod 'r9 reg off)
            (error "I/O address out of range for IO-Store:" n))))

;; ast compilations
(define (prog->assembly [prog : Prog]) : String
  (string-join (map instr->string (compile-prog prog)) "\n"))

(define (compile-prog [prog : Prog]) : (Listof Instr)
    (append (list (Ldi 'r9 io-base) ;; I/O map address register
                  (Ldi 'r2 (+ 240 stack-bias)) ;; setting up stack pointer
                  (Ldi 'r7 0)   ;; setting up heap pointer
                  (Ldi 'r6 (value->bits #f)) ;; r6 is the false register
                  (IO-Store 'r0 253)) ;; set number display to unsigned
            (compile-clear-chars) ;; clear char buffer at start
            (compile-clear-screen) ;; clear screen at start
            (compile-statement-block (Prog-stms prog) '() #f) ;; compile the actual program
            (if (untyped?) '() (append
            (list (Jmp 'done)
                  (Label 'error)) ;; error handling
            (compile-clear-chars)
            (list (Ldi 'r14 247)
                  (Ldi 'r1 (char->display-code #\E))
                  (Str 'r14 'r1 0)
                  (Ldi 'r1 (char->display-code #\R))
                  (Str 'r14 'r1 0)
                  (Str 'r14 'r1 0))
            (compile-push-chars)))
            (list (Label 'done) ;; finish execution
                  (Hlt))))

;; variables introduced in this block are popped off the stack when it ends.
(define (compile-statement-block [sb : StatementBlock] [cenv : CEnv] [pop? : Boolean #t]) : (Listof Instr)
    (let loop : (Listof Instr)
            ([stms : (Listof Statement) (StatementBlock-stms sb)]
             [env  : CEnv               cenv])
        (match stms
            ['()        (let ((n (- (length env) (length cenv))))
                            (if (and pop? (> n 0)) (list (Adi 'r2 n)) '()))]
            [(cons s t) (let ((r (compile-statement s env)))
                             (append (car r) (loop t (cdr r))))])))

;; returns the instructions and the env for the statements that follow
(define (compile-statement [s : Statement] [cenv : CEnv]) : (Pairof (Listof Instr) CEnv)
    (match s
        [(PrintNum e)           (cons (compile-print-num e cenv) cenv)]
        [(WriteChar e)          (cons (compile-write-char e cenv) cenv)]
        [(PushChars)            (cons (compile-push-chars) cenv)]
        [(ClearChars)           (cons (compile-clear-chars) cenv)]
        [(SetPixel x y v)       (cons (compile-set-pixel x y v cenv) cenv)]
        [(PushScreen)           (cons (compile-push-screen) cenv)]
        [(ClearScreen)          (cons (compile-clear-screen) cenv)]
        [(If c b)               (cons (compile-if c b cenv) cenv)]
        [(IfElse c b1 b2)       (cons (compile-if-else c b1 b2 cenv) cenv)]
        [(While c b)            (cons (compile-while c b cenv) cenv)]
        [(Assignment id e p?)   (compile-assignment id e p? cenv)]
        [(HeapPut e)            (cons (compile-heap-put e cenv) cenv)]
        [(HeapSet p e)          (cons (compile-heap-set p e cenv) cenv)]))

(define (compile-push-chars)    : (Listof Instr) (list (IO-Store 'r0 248)))
(define (compile-clear-chars)   : (Listof Instr) (list (IO-Store 'r0 249)))
(define (compile-push-screen)   : (Listof Instr) (list (IO-Store 'r0 245)))
(define (compile-clear-screen)  : (Listof Instr) (list (IO-Store 'r0 246)))

(define (compile-print-num [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e cenv)
            (assert-integer 'r1)
            (decode-integer)
            (list (IO-Store 'r1 250))))

(define (compile-write-char [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e cenv)
            (assert-char 'r1)
            (decode-char)
            (list (IO-Store 'r1 247))))

(define (compile-set-pixel [x : Expr] [y : Expr] [v : Expr] [cenv : CEnv]) : (Listof Instr)
    (let ((pixel-off (gensym 'set-pixel)) (done (gensym 'set-pixel)))
    (append (compile-expr x cenv)
            (decode-integer)
            (list (IO-Store 'r1 240))
            (compile-expr y cenv)
            (decode-integer)
            (list (IO-Store 'r1 241))
            (compile-expr v cenv)
            (list (Cmp 'r1 'r6)
            (Brh 'eq pixel-off)
            (IO-Store 'r0 242)
            (Jmp done)
            (Label pixel-off)
            (IO-Store 'r0 243)
            (Label done)))))

(define (compile-if [c : Expr] [b : StatementBlock] [cenv : CEnv]) : (Listof Instr)
    (let ((end-if (gensym 'if)))
    (append (compile-expr c cenv)
            (assert-boolean 'r1)
            (list (Cmp 'r1 'r6)
                  (Brh 'eq end-if))
            (compile-statement-block b cenv)
            (list (Label end-if)))))

(define (compile-if-else [c : Expr] [b1 : StatementBlock] [b2 : StatementBlock] [cenv : CEnv]) : (Listof Instr)
    (let ((end-if (gensym 'ifelse)) (else-branch (gensym 'ifelse)))
    (append (compile-expr c cenv)
            (assert-boolean 'r1)
            (list (Cmp 'r1 'r6)
                  (Brh 'eq else-branch))
            (compile-statement-block b1 cenv)
            (list (Jmp end-if)
                  (Label else-branch))
            (compile-statement-block b2 cenv)
            (list (Label end-if)))))

(define (compile-while [c : Expr] [b : StatementBlock] [cenv : CEnv]) : (Listof Instr)
    (let ((loop-start (gensym 'while-start)) (loop-end (gensym 'while-end)))
    (append (list (Label loop-start))
            (compile-expr c cenv)
            (assert-boolean 'r1)
            (list (Cmp 'r1 'r6)
                  (Brh 'eq loop-end))
            (compile-statement-block b cenv)
            (list (Jmp loop-start)
                  (Label loop-end)))))

;; a new variable gets pushed onto the stack,
;; reassigning an existing one overwrites its slot in place,
;; pointer assignments go on the heap (r7 is the heap pointer cause why not?)
(define (compile-assignment [id : String] [e : Expr] [pointer? : Boolean] [cenv : CEnv]) : (Pairof (Listof Instr) CEnv)
    (let ((overwrite? (member id cenv)))
    (cons 
        (append     (compile-expr e cenv)
                    (if pointer?
                        (append
                        (list (Str 'r7 'r1 0)   ;; put expr value into heap
                              (Mov 'r7 'r1))    ;; put addr into r1
                              (encode-pointer)  ;; encode tag
                        (list (Adi 'r7 1)))     ;; inc heap pointer
                        '())
                    (if overwrite?
                        (stack-store id cenv 'r1)
                        (Push 'r1))) 
        (if overwrite? cenv (cons id cenv)))))

;; puts some value on the heap
(define (compile-heap-put [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append     (compile-expr e cenv)
                (list (Str 'r7 'r1 0)   ;; put expr value into heap
                      (Adi 'r7 1))))    ;; inc heap pointer

;; overwrites the heap value that pointer p points to
(define (compile-heap-set [p : Expr] [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append     (compile-expr p cenv)
                (decode-type pointer-shift)             ;; strip the tag only: r1 = addr (don't load through it)
                (if (uses-r8? e)
                    (append (Push 'r1)
                            (compile-expr e (cons #f cenv))
                            (Pop 'r8))
                    (cons (Mov 'r1 'r8)                 ;; r8 = addr
                          (compile-expr e cenv)))
                (list (Str 'r8 'r1 0))))                ;; put expr value at addr

;; declaring it right now: r1 is the return register
(define (compile-expr [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (match e
        [(Lit d)        (list (Ldi 'r1 (value->bits d)))]
        [(Var id)       (stack-load id cenv 'r1)]
        [(Op0 op)       (compile-operation op)]
        [(Op1 op e)     (compile-op1 op e cenv)]
        [(Op2 op e1 e2) (compile-op2 op e1 e2 cenv)]))

(define (compile-op1 [op : Symbol] [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e cenv)
            (compile-operation op)))

(define (compile-op2 [op : Symbol] [e1 : Expr] [e2 : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e1 cenv)
            (if (uses-r8? e2)
                (append (Push 'r1) (compile-expr e2 (cons #f cenv)) (Pop 'r8))
                (cons (Mov 'r1 'r8) (compile-expr e2 cenv)))
            (compile-operation op)))

(define (uses-r8? [e : Expr]) : Boolean
    (match e
        [(Op1 _ e)  (uses-r8? e)]
        [(Op2 _ _ _) #t]
        [_          #f]))

(define (compile-operation [op : Symbol]) : (Listof Instr)
    (match op
        ;; Op0
        ['RAND  (append (list (IO-Load 'r1 254))
                        (encode-integer))]
        ;; Op1
        ['drf   (append 
                        (assert-pointer 'r1)
                        (decode-pointer))]
        ['ctrl_bit 
                (let ((loop (gensym 'ctrl_bit)) (end (gensym 'ctrl_bit)) (done (gensym 'ctrl_bit)))
                (list   (IO-Load 'r10 255)
                        (Ldi 'r11 #b1)
                        (Ldi 'r12 (value->bits 1))
                        (Ldi 'r13 0)
                        (Label loop)
                        (Cmp 'r1 'r13)
                        (Brh 'eq end)
                        (Rsh 'r10 'r10)
                        (Sub 'r1 'r12 'r1)
                        (Jmp loop)
                        (Label end)
                        (And 'r11 'r10 'r10)
                        (Ldi 'r1 (value->bits #t))
                        (Cmp 'r10 'r13)
                        (Brh 'ne done)
                        (Ldi 'r1 (value->bits #f))
                        (Label done)))]
        ['not   (let ((end (gensym 'not)))
                (list   (Cmp 'r1 'r6)               ;; anything but #f is truthy
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'eq end)
                        (Ldi 'r1 (value->bits #f))
                        (Label end)))]
        ;; Op2
        ['+     (append 
                        (assert-integer 'r1)
                        (assert-integer 'r8)
                        (list (Add 'r1 'r8 'r1)))]
        ['+*    (append 
                        (assert-integer 'r1)
                        (decode-integer)
                        (assert-pointer 'r8)
                        (list (Mov 'r1 'r3)
                              (Mov 'r8 'r1))
                        (decode-type pointer-shift)
                        (list (Add 'r1 'r3 'r1))
                        (encode-pointer))]
        ['-     (append 
                        (assert-integer 'r1)
                        (assert-integer 'r8)
                        (list (Sub 'r8 'r1 'r1)))]
        ['*     (let ((loop (gensym 'mult)) (done (gensym 'mult)))
                (append
                (assert-integer 'r1)
                (assert-integer 'r8)
                (list (Ldi 'r3 (value->bits 0))
                      (Ldi 'r4 (value->bits 0))
                      (Ldi 'r11 (value->bits 1))
                      (Label loop)
                      (Cmp 'r8 'r4)
                      (Brh 'eq done)
                      (Add 'r3 'r1 'r3)
                      (Sub 'r8 'r11 'r8)
                      (Jmp loop)
                      (Label done)
                      (Mov 'r3 'r1))))]
        ['eq?   (let ((end (gensym 'eq)))
                (append 
                  (list (Cmp 'r1 'r8)
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'eq end)
                        (Ldi 'r1 (value->bits #f))
                        (Label end))))]
        ['<     (let ((end (gensym 'lt)))
                (append 
                  (list (Cmp 'r8 'r1)
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'lt end)
                        (Ldi 'r1 (value->bits #f))
                        (Label end))))]
        ['>     (let ((end (gensym 'gt)))
                (append 
                  (list (Cmp 'r1 'r8)
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'lt end)
                        (Ldi 'r1 (value->bits #f))
                        (Label end))))]
        ['and   (let ((end (gensym 'and)))
                (append 
                  (list (Cmp 'r8 'r6)
                        (Brh 'ne end)
                        (Mov 'r6 'r1)
                        (Label end))))]
        ['or    (let ((end (gensym 'or)))
                (append
                  (list (Cmp 'r8 'r6)
                        (Brh 'eq end)
                        (Mov 'r8 'r1)
                        (Label end))))]
        ['get_pixel   
                (append
                (assert-integer 'r1)
                (assert-integer 'r8)
                (decode-integer 'r8)
                (decode-integer)
                (list (IO-Store 'r8 240)
                      (IO-Store 'r1 241)
                      (IO-Load 'r1 244))
                (encode-integer))]))