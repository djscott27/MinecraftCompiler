  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r3 253
  STR r3 r0
  LDI r1 7
  LDI r3 3
  SUB r1 r3 r0
  BRH NE .ifelse748
  LDI r1 4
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
  SUB r3 r1 r1
  ADI r2 -1
  STR r2 r1
  LDI r15 1
  AND r1 r15 r1
  LDI r15 0
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 1
  LDI r4 1
  LDI r5 0
.decode749
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode749
  LDI r14 250
  STR r14 r1
  LDI r1 5
  ADI r2 -1
  STR r2 r1
  LDI r15 3
  AND r1 r15 r1
  LDI r15 1
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.decode750
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode750
  LDI r14 247
  STR r14 r1
  JMP .ifelse747
.ifelse748
  LDI r1 14
  ADI r2 -1
  STR r2 r1
  LDI r1 16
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
  ADI r2 -1
  STR r2 r1
  LDI r15 1
  AND r1 r15 r1
  LDI r15 0
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 1
  LDI r4 1
  LDI r5 0
.decode751
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode751
  LDI r14 250
  STR r14 r1
  LDI r1 33
  ADI r2 -1
  STR r2 r1
  LDI r15 3
  AND r1 r15 r1
  LDI r15 1
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.decode752
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode752
  LDI r14 247
  STR r14 r1
.ifelse747
  LDI r1 3
  LDI r3 3
  SUB r1 r3 r0
  BRH NE .if753
  LDI r1 37
  ADI r2 -1
  STR r2 r1
  LDI r15 3
  AND r1 r15 r1
  LDI r15 1
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.decode754
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode754
  LDI r14 247
  STR r14 r1
.if753
  LDI r1 7
  LDI r3 3
  SUB r1 r3 r0
  BRH NE .ifelse756
  LDI r1 9
  ADI r2 -1
  STR r2 r1
  LDI r15 3
  AND r1 r15 r1
  LDI r15 1
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.decode757
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode757
  LDI r14 247
  STR r14 r1
  JMP .ifelse755
.ifelse756
  LDI r1 113
  ADI r2 -1
  STR r2 r1
  LDI r15 3
  AND r1 r15 r1
  LDI r15 1
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.decode758
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode758
  LDI r14 247
  STR r14 r1
  LDI r1 2
  ADI r2 -1
  STR r2 r1
  LDI r1 4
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
  ADI r2 -1
  STR r2 r1
  LDI r1 8
  ADI r2 -1
  STR r2 r1
  LDI r1 6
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
  SUB r3 r1 r1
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
  ADI r2 -1
  STR r2 r1
  LDI r15 1
  AND r1 r15 r1
  LDI r15 0
  SUB r1 r15 r0
  BRH NE .error
  LOD r2 r1
  ADI r2 1
  LDI r3 1
  LDI r4 1
  LDI r5 0
.decode759
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode759
  LDI r14 250
  STR r14 r1
.ifelse755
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