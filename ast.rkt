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
    SetPixel
    PushScreen
    ClearScreen
    If
    IfElse
    While
    Assignment
    HeapPut
    HeapSet))

;; statement blocks are surrounded by {}
(struct StatementBlock ([stms : (Listof Statement)]) #:prefab)

(struct PrintNum    ([e : Expr]) #:prefab)
(struct WriteChar   ([e : Expr]) #:prefab)
(struct PushChars   () #:prefab)
(struct ClearChars  () #:prefab)
(struct SetPixel    ([x : Expr] [y : Expr] [v : Expr]) #:prefab)
(struct PushScreen  () #:prefab)
(struct ClearScreen () #:prefab)
(struct If          ([cond : Expr] [b : StatementBlock]) #:prefab)
(struct IfElse      ([cond : Expr] [b1 : StatementBlock] [b2 : StatementBlock]) #:prefab)
(struct While       ([cond : Expr] [b : StatementBlock]) #:prefab)
(struct Assignment  ([id : String] [e : Expr] [pointer? : Boolean]) #:prefab)
(struct HeapPut     ([e : Expr]) #:prefab)
(struct HeapSet     ([p : Expr] [e : Expr]) #:prefab)

;; -----------------------------------------------------------------------
;; Expression types
(define-type Expr (U
    Lit
    Var
    Op0
    Op1
    Op2))

(struct Lit     ([d : (U Boolean Integer Char)]) #:prefab)
(struct Var     ([id : String]) #:prefab)

;; operations are surrounded by []  *how semi-racket of me*
;; prefix-operators
(struct Op0 ([op : Symbol]) #:prefab)
;; operations: 'RAND
(struct Op1 ([op : Symbol] [e : Expr]) #:prefab)
;; operations: 'drf 'not 'ctrl_bit
(struct Op2 ([op : Symbol] [e1 : Expr] [e2 : Expr]) #:prefab)
;; operations: '+ '- 'eq? '< '> 'and 'or