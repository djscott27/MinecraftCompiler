  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r7 0
  LDI r3 253
  STR r3 r0
  LDI r1 0
  ADI r2 -1
  STR r2 r1
.while-start31128
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 10
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31130
  LDI r1 15
.eq31130
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 8
  XOR r1 r3 r1
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .while-end31129
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 2
  LOD r2 r3
  ADI r2 1
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r3 r15 r0
  BRH NE .error
  ADD r1 r3 r1
  STR r2 r1
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 2
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31132
  LDI r1 15
.eq31132
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31131
  LDI r1 67
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31131
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 4
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31134
  LDI r1 15
.eq31134
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31133
  LDI r1 43
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31133
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 6
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31136
  LDI r1 15
.eq31136
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31135
  LDI r1 99
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31135
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 8
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31138
  LDI r1 15
.eq31138
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31137
  LDI r1 99
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31137
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
  LDI r1 10
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  LDI r1 7
  BRH EQ .eq31140
  LDI r1 15
.eq31140
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .if31139
  LDI r1 123
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31139
  JMP .while-start31128
.while-end31129
  LDI r14 248
  STR r14 r0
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