  LDI r14 249
  STR r14 r0
  LDI r2 240
  LDI r7 0
  LDI r3 253
  STR r3 r0
  LDI r1 6
  ADI r2 -1
  STR r2 r1
  LOD r2 r1
  ADI r2 -1
  STR r2 r1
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
  ADD r1 r3 r1
  LOD r2 r3
  ADI r2 1
  SUB r1 r3 r0
  BRH EQ .eq19959
  LDI r1 15
  JMP .eq19960
.eq19959
  LDI r1 7
.eq19960
  LDI r3 7
  SUB r1 r3 r0
  BRH NE .ifelse19958
  LOD r2 r1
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
.decode19961
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19961
  LDI r14 250
  STR r14 r1
  JMP .ifelse19957
.ifelse19958
  LDI r1 0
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
.decode19962
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19962
  LDI r14 250
  STR r14 r1
.ifelse19957
  LDI r1 4
  STR r7 r1
  ADD r7 r0 r1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.encode-pointer19963
  ADD r1 r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .encode-pointer19963
  LDI r3 1
  XOR r1 r3 r1
  LDI r3 1
  ADD r7 r3 r7
  ADI r2 -1
  STR r2 r1
  LOD r2 r1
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
.decode19964
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19964
  LOD r1 r1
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
.decode19965
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19965
  LDI r14 250
  STR r14 r1
  LDI r1 203
  STR r7 r1
  ADD r7 r0 r1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.encode-pointer19966
  ADD r1 r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .encode-pointer19966
  LDI r3 1
  XOR r1 r3 r1
  LDI r3 1
  ADD r7 r3 r7
  ADI r2 -1
  STR r2 r1
  LOD r2 r1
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
.decode19967
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19967
  LOD r1 r1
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
.decode19968
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19968
  LDI r14 247
  STR r14 r1
  LDI r14 248
  STR r14 r0
  LDI r1 195
  ADI r2 -1
  STR r2 r1
  LOD r2 r1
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
.decode19969
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19969
  LOD r1 r1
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
.decode19970
  RSH r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .decode19970
  LDI r14 247
  STR r14 r1
  ADI r2 4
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