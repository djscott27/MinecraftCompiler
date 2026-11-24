  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r7 0
  LDI r3 253
  STR r3 r0
  LDI r1 0
  ADI r2 -1
  STR r2 r1
  LDI r1 7
  ADI r2 -1
  STR r2 r1
.while-start31012
  LOD r2 r1
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31014
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31014
  JMP .error
.bool-assert31014
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .while-end31013
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 2
  LOD r2 r3
  ADI r2 1
  ADI r2 -1
  STR r2 r1
  LDI r15 1
  AND r1 r15 r1
  LDI r15 0
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  ADI r2 -1
  STR r2 r3
  LDI r15 1
  AND r3 r15 r3
  LDI r15 0
  SUB r3 r15 r0
  BRH NE .error
  LOD r2 r3
  ADI r2 1
  ADD r1 r3 r1
  STR r2 r1 1
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 2
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq31016
  LDI r1 15
  JMP .eq31017
.eq31016
  LDI r1 7
.eq31017
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31018
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31018
  JMP .error
.bool-assert31018
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31015
  LDI r1 67
  ADI r2 -1
  STR r2 r1
  LDI r15 7
  AND r1 r15 r1
  LDI r15 3
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 3
  LDI r4 1
  LDI r5 0
.decode31019
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode31019
  LDI r14 247
  STR r14 r1
.if31015
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 4
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq31021
  LDI r1 15
  JMP .eq31022
.eq31021
  LDI r1 7
.eq31022
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31023
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31023
  JMP .error
.bool-assert31023
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31020
  LDI r1 43
  ADI r2 -1
  STR r2 r1
  LDI r15 7
  AND r1 r15 r1
  LDI r15 3
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 3
  LDI r4 1
  LDI r5 0
.decode31024
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode31024
  LDI r14 247
  STR r14 r1
.if31020
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 6
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq31026
  LDI r1 15
  JMP .eq31027
.eq31026
  LDI r1 7
.eq31027
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31028
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31028
  JMP .error
.bool-assert31028
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31025
  LDI r1 99
  ADI r2 -1
  STR r2 r1
  LDI r15 7
  AND r1 r15 r1
  LDI r15 3
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 3
  LDI r4 1
  LDI r5 0
.decode31029
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode31029
  LDI r14 247
  STR r14 r1
.if31025
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 8
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq31031
  LDI r1 15
  JMP .eq31032
.eq31031
  LDI r1 7
.eq31032
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31033
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31033
  JMP .error
.bool-assert31033
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31030
  LDI r1 99
  ADI r2 -1
  STR r2 r1
  LDI r15 7
  AND r1 r15 r1
  LDI r15 3
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 3
  LDI r4 1
  LDI r5 0
.decode31034
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode31034
  LDI r14 247
  STR r14 r1
.if31030
  LOD r2 r1 1
  ADI r2 -1
  STR r2 r1
  LDI r1 10
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq31036
  LDI r1 15
  JMP .eq31037
.eq31036
  LDI r1 7
.eq31037
  LDI r15 7
  SUB r1 r15 r0
  BRH EQ .bool-assert31038
  LDI r15 15
  SUB r1 r15 r0
  BRH EQ .bool-assert31038
  JMP .error
.bool-assert31038
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31035
  LDI r1 123
  ADI r2 -1
  STR r2 r1
  LDI r15 7
  AND r1 r15 r1
  LDI r15 3
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 3
  LDI r4 1
  LDI r5 0
.decode31039
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode31039
  LDI r14 247
  STR r14 r1
  LDI r1 15
  STR r2 r1
.if31035
  JMP .while-start31012
.while-end31013
  LDI r14 248
  STR r14 r0
  ADI r2 2
  JMP .done
.error
  LDI r14 249
  STR r14 r0
  LDI r14 247
  LDI r1 5
  STR r14 r1
  LDI r1 18
  STR r14 r1
  STR r14 r1
  LDI r14 248
  STR r14 r0
.done
  HLT