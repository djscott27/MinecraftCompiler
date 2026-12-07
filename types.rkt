#lang typed/racket
(require "bpu86.rkt")
(provide (all-defined-out))

(define untyped? : (Parameterof Boolean) (make-parameter #f))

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
        [(and (untyped?) (integer? v))  v]
        [(and (untyped?) (char? v))     (char->display-code v)]
        [(integer? v)   (arithmetic-shift v int-shift)]
        [(char?    v)   (bitwise-ior (arithmetic-shift (char->display-code v) char-shift) type-char)]
        [(eq? v #t)     b-true]
        [(eq? v #f)     b-false]))

(define (encode-type [shift : Integer] [type : Integer]) : (Listof Instr)
    (define (shift-instr [s : Integer]) : (Listof Instr)
        (if (zero? s)
            '()
            (cons (Lsh 'r1 'r1) (shift-instr (sub1 s)))))
    (if (untyped?)
        '()
        (append (shift-instr shift) (list (Ldi 'r3 type) (Xor 'r1 'r3 'r1)))))

(define (encode-integer) : (Listof Instr) (encode-type int-shift type-int))
(define (encode-pointer) : (Listof Instr) (encode-type pointer-shift type-pointer))

(: decode-type (->* (Integer) (Reg) (Listof Instr)))
(define (decode-type shift [r 'r1])
    (if (or (untyped?) (eq? shift 0))
        '()
        (cons (Rsh r r) (decode-type (sub1 shift) r))))

(define (decode-integer [r : Reg 'r1]) : (Listof Instr) (decode-type int-shift r))
(define (decode-char)    : (Listof Instr) (decode-type char-shift))
(define (decode-pointer) : (Listof Instr) (append (decode-type pointer-shift) (list (Lod 'r1 'r1 0))))

;; assertions
;; r15 is reserved for assertions
(define (assert-type [mask : Integer] [type : Integer]) : (-> Reg (Listof Instr))
    (λ ([r : Reg])
        (cond
          [(untyped?) '()]
          [(zero? type)
            (list   (Ldi 'r15 mask)
                    (And r 'r15 'r0)
                    (Brh 'ne 'error))]
          [else
            (list   (Ldi 'r15 mask)
                    (And r 'r15 'r15)
                    (Adi 'r15 (- type))
                    (Brh 'ne 'error))])))

(define assert-integer : (-> Reg (Listof Instr)) (assert-type int-mask type-int))
(define assert-char    : (-> Reg (Listof Instr)) (assert-type char-mask type-char))
(define assert-pointer : (-> Reg (Listof Instr)) (assert-type pointer-mask type-pointer))
(define assert-boolean : (-> Reg (Listof Instr))
    ;; true (0b0111) and false (0b1111) differ only in bit 3,
    ;; so r is a boolean iff (r & ~0b1000) == 0b0111
    (λ ([r : Reg])
        (if (untyped?) '()
        (list   (Ldi 'r15 (bitwise-and #xFF (bitwise-not (bitwise-xor b-true b-false))))
                (And r 'r15 'r15)
                (Adi 'r15 (- b-true))
                (Brh 'ne 'error)))))