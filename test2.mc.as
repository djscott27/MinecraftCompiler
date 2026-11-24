  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r3 253
  STR r3 r0
  LDI r1 3
  LDI r3 3
  SUB r1 r3 r0
  BRH NE .ifelse761
  LDI r1 101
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
.decode762
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode762
  LDI r14 247
  STR r14 r1
  LDI r1 61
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
.decode763
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode763
  LDI r14 247
  STR r14 r1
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
.decode764
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode764
  LDI r14 247
  STR r14 r1
  LDI r1 4
  ADI r2 -1
  STR r2 r1
  LDI r1 2
  ADI r2 -1
  STR r2 r1
  LDI r1 10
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
.decode765
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode765
  LDI r14 250
  STR r14 r1
  JMP .ifelse760
.ifelse761
  LDI r1 2
  ADI r2 -1
  STR r2 r1
  LDI r1 0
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
.decode766
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode766
  LDI r14 250
  STR r14 r1
.ifelse760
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