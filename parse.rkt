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
        [(Tok_If)           (parse-if (cdr tokens))]
        [(Tok_While)        (parse-while (cdr tokens))]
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
        [(Tok_OpenParen)    (parse-op (cdr tokens))]
        [_                  (error "Parser error: expected valid expression token")]))

(define (parse-op [tokens : (Listof Token)]) : (Pairof Expr (Listof Token))
    (let ((op (match (car tokens)
                [(Tok_Deref)    'drf]
                [(Tok_Add)      '+]
                [(Tok_Sub)      '-]
                [(Tok_EqComp)   'eq?]
                [(Tok_And)      'and]
                [(Tok_Or)       'or]
                [(Tok_Not)      'not]
                [_         (error "Parser error: unknown operator")]))) 
    (let*  ((pe1 (parse-expr (cdr tokens)))
            (e1  (car pe1)))
    (if (and (pair? (cdr pe1)) (Tok_CloseParen? (cadr pe1)))
        (cons (Op1 op e1) (cddr pe1))
    (let*  ((pe2 (parse-expr (cdr pe1)))
            (e2  (car pe2))
            (r   (cdr pe2)))
    (if (and (pair? r) (Tok_CloseParen? (car r)))
        (cons (Op2 op e1 e2) (cdr r))
        (error "Parser error: expected close paren at the end of operation")))))))