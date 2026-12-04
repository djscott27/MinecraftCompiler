#lang typed/racket
(provide (all-defined-out))

;; Reserved registers:
;; r1 - return register
;; r2 - stack pointer
;; r6 - #f register
;; r7 - heap pointer
;; r8 - 2nd arg
;; r9 - I/O base address (248)
;; r15 - assertions

;; ---------------------------------------------------------------
;; Operand types

(define-type Reg (U 'r0 'r1 'r2 'r3 'r4 'r5 'r6 'r7
                    'r8 'r9 'r10 'r11 'r12 'r13 'r14 'r15))
(define-type Cond (U 'eq 'ne 'ge 'lt))
(define-type Addr (U Symbol Integer))   ; label name or raw address

;; ---------------------------------------------------------------
;; Instructions from the ISA

(struct Label ([name : Symbol]))
(struct Nop   ())
(struct Hlt   ())
(struct Add   ([a1 : Reg] [a2 : Reg] [dst : Reg]))
(struct Sub   ([a1 : Reg] [a2 : Reg] [dst : Reg]))
(struct Nor   ([a1 : Reg] [a2 : Reg] [dst : Reg]))
(struct And   ([a1 : Reg] [a2 : Reg] [dst : Reg]))
(struct Xor   ([a1 : Reg] [a2 : Reg] [dst : Reg]))
(struct Rsh   ([a1 : Reg] [dst : Reg]))
(struct Ldi   ([a  : Reg] [imm : Integer]))
(struct Adi   ([a  : Reg] [imm : Integer]))
(struct Jmp   ([add : Addr]))
(struct Brh   ([c : Cond] [add : Addr]))
(struct Cal   ([add : Addr]))
(struct Ret   ())
(struct Lod   ([a : Reg] [b : Reg] [offset : Integer]))
(struct Str   ([a : Reg] [b : Reg] [offset : Integer]))

(define-type Instr
  (U Label
     Nop Hlt
     Add Sub Nor And Xor Rsh
     Ldi Adi
     Jmp Brh Cal Ret
     Lod Str))

;; ---------------------------------------------------------------
;; Pseudo Instructions from the ISA
;; written in resolution form so I don't have to print as much :)
(define (Cmp [a : Reg] [b : Reg]) : Instr
  (Sub a b 'r0))

(define (Mov [a : Reg] [c : Reg]) : Instr
  (Add a 'r0 c))

(define (Lsh [a : Reg] [c : Reg]) : Instr
  (Add a a c))

(define (Inc [a : Reg]) : Instr
  (Adi a 1))

(define (Dec [a : Reg]) : Instr
  (Adi a -1))

(define (Not [a : Reg] [c : Reg]) : Instr
  (Nor a 'r0 c))

(define (Neg [a : Reg] [c : Reg]) : Instr
  (Sub 'r0 a c))

;; ---------------------------------------------------------------
;; stack stuff (lives in the 240 bytes of free memory)
;; I HEREBY DECLARE: R2 IS THE STACK POINTER! 
;; r2 is kept stack-bias above the real top of stack so that the whole
;; -8..7 LOD/STR offset range is usable: slot k lives at r2 + (k - stack-bias).
(define stack-bias 8)

(define (Push [a : Reg]) : (Listof Instr)
  (list (Adi 'r2 -1)
        (Str 'r2 a (- stack-bias))))

(define (Pop [a : Reg]) : (Listof Instr)
  (list (Lod 'r2 a (- stack-bias))
        (Adi 'r2 1)))

;; ---------------------------------------------------------------
;; Printing
(define (addr->string [a : Addr]) : String
  (if (symbol? a) (format ".~a" a) (number->string a)))

(define (mem-op [name : String] [a : Reg] [b : Reg] [off : Integer]) : String
  (if (zero? off)
      (format "  ~a ~a ~a" name a b)
      (format "  ~a ~a ~a ~a" name a b off)))

(define (instr->string [i : Instr]) : String
  (match i
    [(Label n)     (format ".~a" n)]
    [(Nop)         "  NOP"]
    [(Hlt)         "  HLT"]
    [(Add a b c)   (format "  ADD ~a ~a ~a" a b c)]
    [(Sub a b c)   (format "  SUB ~a ~a ~a" a b c)]
    [(Nor a b c)   (format "  NOR ~a ~a ~a" a b c)]
    [(And a b c)   (format "  AND ~a ~a ~a" a b c)]
    [(Xor a b c)   (format "  XOR ~a ~a ~a" a b c)]
    [(Rsh a c)     (format "  RSH ~a ~a" a c)]
    [(Ldi a n)     (format "  LDI ~a ~a" a n)]
    [(Adi a n)     (format "  ADI ~a ~a" a n)]
    [(Jmp addr)    (format "  JMP ~a" (addr->string addr))]
    [(Brh c addr)  (format "  BRH ~a ~a"
                           (string-upcase (symbol->string c))
                           (addr->string addr))]
    [(Cal addr)    (format "  CAL ~a" (addr->string addr))]
    [(Ret)         "  RET"]
    [(Lod a b off) (mem-op "LOD" a b off)]
    [(Str a b off) (mem-op "STR" a b off)]))