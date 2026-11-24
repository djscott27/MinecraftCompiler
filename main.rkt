#lang typed/racket
(require "lexer.rkt")
(require "parse.rkt")
(require "compile.rkt")
(require "tokens.rkt")
(require "ast.rkt")
(provide (all-from-out "lexer.rkt"))
(provide (all-from-out "parse.rkt"))
(provide (all-from-out "compile.rkt"))
(provide read-source tokenize-file parse-file)

;; Reads the entire contents of a source file into a string
(define (read-source [path : Path-String]) : String
    (unless (file-exists? path)
        (error "file not found: ~a" path))
    (file->string path))

(define (tokenize-file [path : Path-String]) : (Listof Token)
    (tokenize (read-source path)))

(define (parse-file [path : Path-String]) : Prog
    (parse (tokenize-file path)))

(define (compile-file [path : Path-String]) : String
    (prog->assembly (parse-file path)))

(module+ main
    (define files : (Listof String)
        (vector->list (current-command-line-arguments)))
    (when (not (eq? (length files) 2))
        (eprintf "usage: racket main.rkt <file> <out>\n")
        (exit 1))
    (define input : String (first files))
    (define out-path : String (second files))
    (define asm : String (compile-file input))
    (with-output-to-file out-path
        (lambda () (display asm))
        #:exists 'replace)
    (printf "~a -> ~a\n" input out-path))
