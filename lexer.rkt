#lang typed/racket
(require "tokens.rkt")
(provide tokenize)

(define (try-regex-scan [re : Regexp] [str : String]) : (U String False)
  (let ([match-pos (regexp-match-positions re str)])
    (and match-pos (substring str (cdar match-pos)))))

(define (try-tokens [str : String]) : (Pairof String Token)
  (define token-regex-lst : (Listof (Pairof Regexp Symbol))
    (list (cons #px"^print\\_num\\b"    'Tok_PrintNum)
          (cons #px"^write\\_char\\b"   'Tok_WriteChar)
          (cons #px"^push\\_chars\\b"   'Tok_PushChars)
          (cons #px"^clear\\_chars\\b"  'Tok_ClearChars)
          (cons #px"^set\\_pixel\\b"    'Tok_SetPixel)
          (cons #px"^get\\_pixel\\b"    'Tok_GetPixel)
          (cons #px"^push\\_screen\\b"  'Tok_PushScreen)
          (cons #px"^clear\\_screen\\b" 'Tok_ClearScreen)
          (cons #px"^if\\b"             'Tok_If)
          (cons #px"^else\\b"           'Tok_Else)
          (cons #px"^while\\b"          'Tok_While)
          (cons #px"^put\\b"            'Tok_HeapPut)
          (cons #px"^set\\b"            'Tok_HeapSet)
          (cons #px"^RAND\\b"           'Tok_Rand)
          (cons #px"^\\d+"              'Tok_Int)
          (cons #px"^(true|false)\\b"   'Tok_Bool)
          (cons #px"^'[0-9A-Za-z .!?]'" 'Tok_Char)
          (cons #px"^eq\\?"             'Tok_EqComp)
          (cons #px"^<"                 'Tok_LtComp)
          (cons #px"^>"                 'Tok_GtComp)
          (cons #px"^and\\b"            'Tok_And)
          (cons #px"^or\\b"             'Tok_Or)
          (cons #px"^ctrl\\_bit\\b"     'Tok_ControllerBit)
          (cons #px"^not\\b"            'Tok_Not)
          (cons #px"^\\=\\*"            'Tok_PointerAssign)
          (cons #px"^\\="               'Tok_Assign)
          (cons #px"^drf\\b"            'Tok_Deref)
          (cons #px"^\\+\\*"            'Tok_PointerAdd)
          (cons #px"^\\+"               'Tok_Add)
          (cons #px"^\\-"               'Tok_Sub)
          (cons #px"^\\*"               'Tok_Mult)
          (cons #px"^\\["               'Tok_OpenSquare)
          (cons #px"^\\]"               'Tok_CloseSquare)
          (cons #px"^\\{"               'Tok_OpenBracket)
          (cons #px"^\\}"               'Tok_CloseBracket)
          (cons #px"^[a-zA-Z]\\w*"      'Tok_Id)))

  (let rec ([lst : (Listof (Pairof Regexp Symbol)) token-regex-lst])
    (match lst
      ['() (error "Lexer error: could not tokenize input")]
      [(cons h t)
       (define re (car h))
       (define tag (cdr h))
       (define result (try-regex-scan re str))
       (if result
           (let ([matched (substring str 0 (- (string-length str) (string-length result)))])
             (cons result
                   (match tag
                     ['Tok_PrintNum       (Tok_PrintNum)]
                     ['Tok_WriteChar      (Tok_WriteChar)]
                     ['Tok_PushChars      (Tok_PushChars)]
                     ['Tok_ClearChars     (Tok_ClearChars)]
                     ['Tok_SetPixel       (Tok_SetPixel)]
                     ['Tok_GetPixel       (Tok_GetPixel)]
                     ['Tok_PushScreen     (Tok_PushScreen)]
                     ['Tok_ClearScreen    (Tok_ClearScreen)]
                     ['Tok_If             (Tok_If)]
                     ['Tok_Else           (Tok_Else)]
                     ['Tok_While          (Tok_While)]
                     ['Tok_HeapPut        (Tok_HeapPut)]
                     ['Tok_HeapSet        (Tok_HeapSet)]
                     ['Tok_Rand           (Tok_Rand)]
                     ['Tok_Int            (Tok_Int (assert (string->number matched) exact-integer?))]
                     ['Tok_Bool           (Tok_Bool (string=? matched "true"))]
                     ['Tok_Char           (Tok_Char (string-ref matched 1))]
                     ['Tok_PointerAssign  (Tok_PointerAssign)]
                     ['Tok_Assign         (Tok_Assign)]
                     ['Tok_Deref          (Tok_Deref)]
                     ['Tok_EqComp         (Tok_EqComp)]
                     ['Tok_LtComp         (Tok_LtComp)]
                     ['Tok_GtComp         (Tok_GtComp)]
                     ['Tok_And            (Tok_And)]
                     ['Tok_Or             (Tok_Or)]
                     ['Tok_ControllerBit  (Tok_ControllerBit)]
                     ['Tok_Not            (Tok_Not)]
                     ['Tok_PointerAdd     (Tok_PointerAdd)]
                     ['Tok_Add            (Tok_Add)]
                     ['Tok_Sub            (Tok_Sub)]
                     ['Tok_Mult           (Tok_Mult)]
                     ['Tok_OpenSquare     (Tok_OpenSquare)]
                     ['Tok_CloseSquare    (Tok_CloseSquare)]
                     ['Tok_OpenBracket    (Tok_OpenBracket)]
                     ['Tok_CloseBracket   (Tok_CloseBracket)]
                     ['Tok_Id             (Tok_Id matched)])))
           (rec t))])))

(define (tokenize [str : String]) : (Listof Token)
    (define trimmed (string-trim str #:right? #f))
    (if (non-empty-string? trimmed)
        (match (try-tokens trimmed)
            [(cons remaining tok)   (append (list tok) (tokenize remaining))])
        '()))
