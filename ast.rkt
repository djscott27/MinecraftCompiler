;; lang AST
#lang typed/racket
(provide (all-defined-out))

;; Program type / AST Root
(struct Prog ([stms : StatementBlock]) #:prefab)

;; -----------------------------------------------------------------------
;; Statement types
(define-type Statement (U 
    PrintNum
    WriteChar
    PushChars
    ClearChars
    If
    IfElse
    While
    Assignment))

;; statement blocks are surrounded by {}
(struct StatementBlock ([stms : (Listof Statement)]) #:prefab)

(struct PrintNum    ([e : Expr]) #:prefab)
(struct WriteChar   ([e : Expr]) #:prefab)
(struct PushChars   () #:prefab)
(struct ClearChars  () #:prefab)
(struct If          ([cond : Expr] [b : StatementBlock]) #:prefab)
(struct IfElse      ([cond : Expr] [b1 : StatementBlock] [b2 : StatementBlock]) #:prefab)
(struct While       ([cond : Expr] [b : StatementBlock]) #:prefab)
(struct Assignment  ([id : String] [e : Expr] [pointer? : Boolean]) #:prefab)

;; -----------------------------------------------------------------------
;; Expression types
(define-type Expr (U
    Lit
    Var
    Op1
    Op2))

(struct Lit ([d : (U Boolean Integer Char)]) #:prefab)
(struct Var ([id : String]) #:prefab)

;; operations are surrounded by ()  *how racket of me*
;; prefix-operators
(struct Op1 ([op : Symbol] [e : Expr]) #:prefab)
;; operations: 'drf 'not
(struct Op2 ([op : Symbol] [e1 : Expr] [e2 : Expr]) #:prefab)
;; operations: '+ '- 'eq? 'and 'or