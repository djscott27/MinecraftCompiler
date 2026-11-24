#lang typed/racket
(require "bpu86.rkt")
(provide (all-defined-out))

;; ints (not currently doing negatives/signed ints)
(define int-shift  1)
(define int-mask   #b1)
(define type-int   #b0)

;; chars
(define char-shift 3)
(define char-mask  #b111)
(define type-char  #b011)

;; pointers
(define pointer-shift 2)
(define pointer-mask #b11)
(define type-pointer #b01)

;; bools
(define b-true   #b00000111)
(define b-false  #b00001111)

;; converters
(define (char->display-code [c : Char]) : Integer ;; specific display codes listed on ISA
  (cond
    [(char=? c #\space) 0]
    [(char-alphabetic? c) (+ 1 (- (char->integer (char-upcase c)) (char->integer #\A)))]
    [(char=? c #\.) 27]
    [(char=? c #\!) 28]
    [(char=? c #\?) 29]
    [else (error "character not supported by display:" c)]))

(define (value->bits [v : (U Boolean Integer Char)]) : Integer
    (cond
        [(integer? v)   (arithmetic-shift v int-shift)]
        [(char?    v)   (bitwise-ior (arithmetic-shift (char->display-code v) char-shift) type-char)]
        [(eq? v #t)     b-true]
        [(eq? v #f)     b-false]))

(define (encode-pointer) : (Listof Instr)
    (let ((loop (gensym 'encode-pointer)))
    (append (list   (Ldi 'r3 pointer-shift)
                    (Ldi 'r4 1)
                    (Ldi 'r5 0)
                    (Label loop)
                    (Lsh 'r1 'r1)
                    (Sub 'r3 'r4 'r3)
                    (Cmp 'r3 'r5)
                    (Brh 'ne loop)
                    (Ldi 'r3 type-pointer)
                    (Xor 'r1 'r3 'r1)))))

(define (decode-type [shift : Integer]) : (Listof Instr)
    (let ((loop (gensym 'decode)))
    (list   (Ldi 'r3 shift)
            (Ldi 'r4 1)
            (Ldi 'r5 0)
            (Label loop)
            (Rsh 'r1 'r1)
            (Sub 'r3 'r4 'r3)
            (Cmp 'r3 'r5)
            (Brh 'ne loop))))

(define (decode-integer) : (Listof Instr) (decode-type int-shift))
(define (decode-char)    : (Listof Instr) (decode-type char-shift))
(define (decode-pointer) : (Listof Instr) (append (decode-type pointer-shift) (list (Lod 'r1 'r1 0))))

;; assertions
;; r15 is reserved for assertions
(define (assert-type [mask : Integer] [type : Integer]) : (-> Reg (Listof Instr))
    (λ ([r : Reg])
        (append (Push r)
                (list   (Ldi 'r15 mask)
                        (And r 'r15 r)
                        (Ldi 'r15 type)
                        (Cmp r 'r15)
                        (Brh 'ne 'error))
                (Pop r))))

(define assert-integer : (-> Reg (Listof Instr)) (assert-type int-mask type-int))
(define assert-char    : (-> Reg (Listof Instr)) (assert-type char-mask type-char))
(define assert-pointer : (-> Reg (Listof Instr)) (assert-type pointer-mask type-pointer))
(define assert-boolean : (-> Reg (Listof Instr))
    (λ ([r : Reg])
        (let ((correct (gensym 'bool-assert)))
        (list   (Ldi 'r15 b-true)
                (Cmp r 'r15)
                (Brh 'eq correct)
                (Ldi 'r15 b-false)
                (Cmp r 'r15)
                (Brh 'eq correct)
                (Jmp 'error)
                (Label correct)))))