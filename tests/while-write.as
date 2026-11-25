  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r7 0
  LDI r3 253
  LDI r6 15
  STR r3 r0
  LDI r1 0
  ADI r2 -1
  STR r2 r1
.while-start31143
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 10
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31145
  LDI r1 15
.eq31145
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not31146
  LDI r1 15
.not31146
  SUB r1 r6 r0
  BRH EQ .while-end31144
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31148
  LDI r1 15
.eq31148
  SUB r1 r6 r0
  BRH EQ .if31147
  LDI r1 67
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31147
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31150
  LDI r1 15
.eq31150
  SUB r1 r6 r0
  BRH EQ .if31149
  LDI r1 43
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31149
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31152
  LDI r1 15
.eq31152
  SUB r1 r6 r0
  BRH EQ .if31151
  LDI r1 99
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31151
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 8
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31154
  LDI r1 15
.eq31154
  SUB r1 r6 r0
  BRH EQ .if31153
  LDI r1 99
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31153
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 10
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq31156
  LDI r1 15
.eq31156
  SUB r1 r6 r0
  BRH EQ .if31155
  LDI r1 123
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  LDI r14 247
  STR r14 r1
.if31155
  JMP .while-start31143
.while-end31144
  LDI r14 248
  STR r14 r0
.done
  HLT