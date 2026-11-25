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

(define (stack-offset [id : String] [cenv : CEnv]) : Integer
    (let ((off (lookup id cenv)))
        (if (> off 7)
            (error "Variable too deep in the stack to address (offset > 7):" id)
            off)))

;; ast compilations
(define (prog->assembly [prog : Prog]) : String
  (string-join (map instr->string (compile-prog prog)) "\n"))

(define (compile-prog [prog : Prog]) : (Listof Instr)
    (append (compile-clear-chars) ;; clear char buffer at start
            (list (Ldi 'r2 240) ;; setting up stack pointer
                  (Ldi 'r7 0)   ;; setting up heap pointer
                  (Ldi 'r3 253) ;; set number display to unsigned
                  (Ldi 'r6 (value->bits #f)) ;; r6 is the false register
                  (Str 'r3 'r0 0)) 
            (compile-statement-block (Prog-stms prog) '() #f) ;; compile the actual program
            ; (list (Jmp 'done)
            ;       (Label 'error)) ;; error handling
            ; (compile-clear-chars)
            ; (list (Ldi 'r14 247)
            ;       (Ldi 'r1 (char->display-code #\E))
            ;       (Str 'r14 'r1 0)
            ;       (Ldi 'r1 (char->display-code #\R))
            ;       (Str 'r14 'r1 0)
            ;       (Str 'r14 'r1 0))
            ; (compile-push-chars)
            (list (Label 'done) ;; finish execution
                  (Hlt))))

;; threads the env through the block so assignments are visible to later statements.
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
        [(If c b)               (cons (compile-if c b cenv) cenv)]
        [(IfElse c b1 b2)       (cons (compile-if-else c b1 b2 cenv) cenv)]
        [(While c b)            (cons (compile-while c b cenv) cenv)]
        [(Assignment id e p?)   (compile-assignment id e p? cenv)]))

(define (compile-push-chars)  : (Listof Instr) (list (Ldi 'r14 248) (Str 'r14 'r0 0)))
(define (compile-clear-chars) : (Listof Instr) (list (Ldi 'r14 249) (Str 'r14 'r0 0)))

(define (compile-print-num [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e cenv)
            ; (assert-integer 'r1)
            (decode-integer)
            (list (Ldi 'r14 250)
                  (Str 'r14 'r1 0))))

(define (compile-write-char [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (append (compile-expr e cenv)
            ; (assert-char 'r1)
            (decode-char)
            (list (Ldi 'r14 247)
                  (Str 'r14 'r1 0))))

(define (compile-if [c : Expr] [b : StatementBlock] [cenv : CEnv]) : (Listof Instr)
    (let ((end-if (gensym 'if)))
    (append (compile-expr c cenv)
            ; (assert-boolean 'r1)
            (list (Cmp 'r1 'r6)
                  (Brh 'eq end-if))
            (compile-statement-block b cenv)
            (list (Label end-if)))))

(define (compile-if-else [c : Expr] [b1 : StatementBlock] [b2 : StatementBlock] [cenv : CEnv]) : (Listof Instr)
    (let ((end-if (gensym 'ifelse)) (else-branch (gensym 'ifelse)))
    (append (compile-expr c cenv)
            ; (assert-boolean 'r1)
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
            ; (assert-boolean 'r1)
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
                        (list (Str 'r2 'r1 (stack-offset id cenv)))
                        (Push 'r1))) 
        (if overwrite? cenv (cons id cenv)))))

;; declaring it right now: r1 is the return register
(define (compile-expr [e : Expr] [cenv : CEnv]) : (Listof Instr)
    (match e
        [(Lit d)        (list (Ldi 'r1 (value->bits d)))]
        [(Var id)       (list (Lod 'r2 'r1 (stack-offset id cenv)))]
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
        ;; Op1
        ['drf   (append 
                        ; (assert-pointer 'r1)
                        (decode-pointer))]
        ['not   (let ((end (gensym 'not)))
                (list   (Cmp 'r1 'r6)               ;; anything but #f is truthy
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'eq end)
                        (Ldi 'r1 (value->bits #f))
                        (Label end)))]
        ;; Op2
        ['+     (append 
                        ; (assert-integer 'r1)
                        ; (assert-integer 'r8)
                        (list (Add 'r1 'r8 'r1)))]
        ['-     (append 
                        ; (assert-integer 'r1)
                        ; (assert-integer 'r8)
                        (list (Sub 'r8 'r1 'r1)))]
        ['eq?   (let ((end (gensym 'eq)))
                (append 
                  (list (Cmp 'r1 'r8)
                        (Ldi 'r1 (value->bits #t))
                        (Brh 'eq end)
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
                        (Label end))))]))