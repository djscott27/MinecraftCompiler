#lang typed/racket
(require "tokens.rkt")
(require "ast.rkt")
(provide parse)

(define (parse [tokens : (Listof Token)]) : Prog 
    (let ((parsed (parse-statement-block tokens))) 
        (if (empty? (cdr parsed))
            (Prog (car parsed))
            (error "Parser error: tokens remaining after end of program"))))

;; returns statement ast + leftover tokens
(define (parse-statement-block [tokens : (Listof Token)]) : (Pairof StatementBlock (Listof Token))
    (if (and (pair? tokens) (Tok_OpenBracket? (car tokens)))
        (let loop : (Pairof StatementBlock (Listof Token))
                ([ts  : (Listof Token)     (cdr tokens)]
                 [acc : (Listof Statement) '()])
            (cond
                [(empty? ts) (error "Parser error: expected close bracket at end of statement block")]
                [(Tok_CloseBracket? (car ts)) (cons (StatementBlock (reverse acc)) (cdr ts))]
                [else (let ((ps (parse-statement ts)))
                        (loop (cdr ps) (cons (car ps) acc)))]))
        (error "Parser error: expected open bracket at the start of statement block")))

(define (parse-statement [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (match (car tokens)
        [(Tok_PrintNum)     (parse-print-num (cdr tokens))]
        [(Tok_WriteChar)    (parse-write-char (cdr tokens))]
        [(Tok_PushChars)    (cons (PushChars) (cdr tokens))]
        [(Tok_ClearChars)   (cons (ClearChars) (cdr tokens))]
        [(Tok_SetPixel)     (parse-set-pixel (cdr tokens))]
        [(Tok_PushScreen)   (cons (PushScreen) (cdr tokens))]
        [(Tok_ClearScreen)  (cons (ClearScreen) (cdr tokens))]
        [(Tok_If)           (parse-if (cdr tokens))]
        [(Tok_While)        (parse-while (cdr tokens))]
        [(Tok_HeapPut)      (parse-heap-put (cdr tokens))]
        [(Tok_HeapSet)      (parse-heap-set (cdr tokens))]
        [(Tok_Id id)        (if (pair? (cdr tokens))
                                (let ((pointer? (match (second tokens) 
                                        [(Tok_Assign)       #f]
                                        [(Tok_PointerAssign) #t]
                                        [_                  (error "Parser error: failed to parse assignment")])))
                                (parse-assignment id (cdr tokens) pointer?))
                                (error  "Parser error: unknown statement"))]))

(define (parse-print-num [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((pe (parse-expr tokens))
            (e  (car pe))
            (r  (cdr pe)))
    (cons (PrintNum e) r)))

(define (parse-write-char [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((pe (parse-expr tokens))
            (e  (car pe))
            (r  (cdr pe)))
    (cons (WriteChar e) r)))

(define (parse-set-pixel [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((px (parse-expr tokens))
            (x  (car px))
            (py (parse-expr (cdr px)))
            (y  (car py))
            (pv (parse-expr (cdr py)))
            (v  (car pv))
            (r  (cdr pv)))
    (cons (SetPixel x y v) r)))

(define (parse-if [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((pcond (parse-expr tokens))
            (conde (car pcond))
            (pb    (parse-statement-block (cdr pcond)))
            (b1    (car pb))
            (r     (cdr pb)))
    (if (and (pair? r) (Tok_Else? (car r)))
        (let*  ((pb2 (parse-statement-block (cdr r)))
                (b2  (car pb2))
                (r*  (cdr pb2)))
            (cons (IfElse conde b1 b2) r*))
        (cons (If conde b1) r))))

(define (parse-while [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*   ((pcond (parse-expr tokens))
             (conde (car pcond))
             (pb    (parse-statement-block (cdr pcond)))
             (b     (car pb))
             (r     (cdr pb)))
    (cons (While conde b) r)))

(define (parse-heap-put [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((pe     (parse-expr tokens))
            (e      (car pe))
            (r      (cdr pe)))
    (cons (HeapPut e) r)))

(define (parse-heap-set [tokens : (Listof Token)]) : (Pairof Statement (Listof Token))
    (let*  ((pp     (parse-expr tokens))
            (p      (car pp))
            (pe     (parse-expr (cdr pp)))
            (e      (car pe))
            (r      (cdr pe)))
    (cons (HeapSet p e) r)))

(define (parse-assignment [id : String] [tokens : (Listof Token)] [pointer? : Boolean]) : (Pairof Statement (Listof Token))
    (match tokens
        [(cons _ t)          (let*  ((pe (parse-expr t))
                                     (e  (car pe))
                                     (r  (cdr pe)))
                             (cons (Assignment id e pointer?) r))]
        [_                   (error "Parser error: invalid variable assignment")]))

;; returns expr ast + leftover tokens
(define (parse-expr [tokens : (Listof Token)]) : (Pairof Expr (Listof Token))
    (match (car tokens)
        [(Tok_Int l)        (cons (Lit l)  (cdr tokens))]
        [(Tok_Bool l)       (cons (Lit l)  (cdr tokens))]
        [(Tok_Char l)       (cons (Lit l)  (cdr tokens))]
        [(Tok_Id id)        (cons (Var id) (cdr tokens))]
        [(Tok_OpenSquare)   (parse-op (cdr tokens))]
        [_                  (error "Parser error: expected valid expression token")]))

(define (parse-op [tokens : (Listof Token)]) : (Pairof Expr (Listof Token))
    (let ((op (match (car tokens)
                [(Tok_Rand)             'RAND]
                [(Tok_Deref)            'drf]
                [(Tok_PointerAdd)       '+*]
                [(Tok_Add)              '+]
                [(Tok_Sub)              '-]
                [(Tok_Mult)             '*]
                [(Tok_EqComp)           'eq?]
                [(Tok_LtComp)           '<]
                [(Tok_GtComp)           '>]
                [(Tok_And)              'and]
                [(Tok_Or)               'or]
                [(Tok_GetPixel)         'get_pixel]
                [(Tok_ControllerBit)    'ctrl_bit]
                [(Tok_Not)              'not]
                [_                      (error "Parser error: unknown operator")])))
    (if (and (pair? (cdr tokens)) (Tok_CloseSquare? (cadr tokens)))
        (cons (Op0 (check-arity op 0)) (cddr tokens))
    (let*  ((pe1 (parse-expr (cdr tokens)))
            (e1  (car pe1)))
    (if (and (pair? (cdr pe1)) (Tok_CloseSquare? (cadr pe1)))
        (cons (Op1 (check-arity op 1) e1) (cddr pe1))
    (let*  ((pe2 (parse-expr (cdr pe1)))
            (e2  (car pe2))
            (r   (cdr pe2)))
    (if (and (pair? r) (Tok_CloseSquare? (car r)))
        (cons (Op2 (check-arity op 2) e1 e2) (cdr r))
        (error "Parser error: expected close square bracket at the end of operation"))))))))

;; returns op if it takes n operands, errors otherwise
(define (check-arity [op : Symbol] [n : Integer]) : Symbol
    (let ((arity (match op
                    ['RAND                    0]
                    [(or 'drf 'ctrl_bit 'not) 1]
                    [_                        2])))
    (if (= n arity)
        op
        (error (format "Parser error: ~a expects ~a operand(s), got ~a" op arity n)))))
