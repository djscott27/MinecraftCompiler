;; All tokens recognized by the Lexer
#lang typed/racket
(provide (all-defined-out))

;; Keyword tokens
(struct Tok_PrintNum        () #:transparent)
(struct Tok_WriteChar       () #:transparent)
(struct Tok_PushChars       () #:transparent)
(struct Tok_ClearChars      () #:transparent)
(struct Tok_If              () #:transparent)
(struct Tok_Else            () #:transparent)
(struct Tok_While           () #:transparent)

;; Tokens that hold data:
(struct Tok_Int     ([n : Integer]) #:transparent)
(struct Tok_Bool    ([b : Boolean]) #:transparent)
(struct Tok_Char    ([c : Char])    #:transparent)
(struct Tok_Id      ([i : String])  #:transparent)

;; Rest of the tokens:
(struct Tok_PointerAssign   () #:transparent)
(struct Tok_Assign          () #:transparent)
(struct Tok_Deref           () #:transparent)
(struct Tok_EqComp          () #:transparent)
(struct Tok_And             () #:transparent)
(struct Tok_Or              () #:transparent)
(struct Tok_Not             () #:transparent)
(struct Tok_Add             () #:transparent)
(struct Tok_Sub             () #:transparent)
(struct Tok_OpenParen       () #:transparent)
(struct Tok_CloseParen      () #:transparent)
(struct Tok_OpenBracket     () #:transparent)
(struct Tok_CloseBracket    () #:transparent)

(define-type Token (U 
    Tok_PrintNum
    Tok_WriteChar
    Tok_PushChars
    Tok_ClearChars
    Tok_If
    Tok_Else
    Tok_While
    Tok_Int 
    Tok_Bool 
    Tok_Char
    Tok_Id 
    Tok_PointerAssign
    Tok_Assign
    Tok_Deref
    Tok_EqComp
    Tok_And
    Tok_Or
    Tok_Not
    Tok_Add
    Tok_Sub
    Tok_OpenParen
    Tok_CloseParen
    Tok_OpenBracket
    Tok_CloseBracket))