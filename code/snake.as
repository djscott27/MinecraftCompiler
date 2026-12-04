  LDI r9 248
  LDI r2 248
  LDI r7 0
  LDI r6 15
  STR r9 r0 5
  STR r9 r0 1
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 155
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 27
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 123
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 147
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 43
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  STR r9 r0
  LDI r1 0
  RSH r1 r1
  STR r9 r1 2
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 30
  STR r7 r1
  ADD r7 r0 r1
  LDI r3 2
  LDI r4 1
  LDI r5 0
.encode-pointer23769
  ADD r1 r1 r1
  SUB r3 r4 r3
  SUB r3 r5 r0
  BRH NE .encode-pointer23769
  LDI r3 1
  XOR r1 r3 r1
  ADI r7 1
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 30
  STR r7 r1
  ADI r7 1
  LDI r1 2
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 6
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 6
  ADI r2 -1
  STR r2 r1 -8
.while-start23770
  LOD r2 r1 -2
  SUB r1 r6 r0
  BRH EQ .while-end23771
  STR r9 r0 -2
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel23772
  STR r9 r0 -6
  JMP .set-pixel23773
.set-pixel23772
  STR r9 r0 -5
.set-pixel23773
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit23775
  SUB r1 r13 r0
  BRH EQ .ctrl_bit23776
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit23775
.ctrl_bit23776
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit23777
  LDI r1 15
.ctrl_bit23777
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23778
  LDI r1 15
.eq23778
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not23779
  LDI r1 15
.not23779
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23780
  ADD r6 r0 r1
.and23780
  SUB r1 r6 r0
  BRH EQ .if23774
  LDI r1 0
  STR r2 r1 -4
.if23774
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit23782
  SUB r1 r13 r0
  BRH EQ .ctrl_bit23783
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit23782
.ctrl_bit23783
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit23784
  LDI r1 15
.ctrl_bit23784
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23785
  LDI r1 15
.eq23785
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not23786
  LDI r1 15
.not23786
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23787
  ADD r6 r0 r1
.and23787
  SUB r1 r6 r0
  BRH EQ .if23781
  LDI r1 2
  STR r2 r1 -4
.if23781
  LDI r1 4
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit23789
  SUB r1 r13 r0
  BRH EQ .ctrl_bit23790
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit23789
.ctrl_bit23790
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit23791
  LDI r1 15
.ctrl_bit23791
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23792
  LDI r1 15
.eq23792
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not23793
  LDI r1 15
.not23793
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23794
  ADD r6 r0 r1
.and23794
  SUB r1 r6 r0
  BRH EQ .if23788
  LDI r1 4
  STR r2 r1 -4
.if23788
  LDI r1 6
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit23796
  SUB r1 r13 r0
  BRH EQ .ctrl_bit23797
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit23796
.ctrl_bit23797
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit23798
  LDI r1 15
.ctrl_bit23798
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23799
  LDI r1 15
.eq23799
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not23800
  LDI r1 15
.not23800
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23801
  ADD r6 r0 r1
.and23801
  SUB r1 r6 r0
  BRH EQ .if23795
  LDI r1 6
  STR r2 r1 -4
.if23795
  LOD r2 r1 -5
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -4
  ADD r1 r0 r8
  LDI r1 4
  ADD r1 r8 r1
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23803
  LDI r1 15
.eq23803
  SUB r1 r6 r0
  BRH EQ .if23802
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  SUB r8 r1 r1
  STR r2 r1 -7
.if23802
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23805
  LDI r1 15
.eq23805
  SUB r1 r6 r0
  BRH EQ .if23804
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  SUB r8 r1 r1
  STR r2 r1 -8
.if23804
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23807
  LDI r1 15
.eq23807
  SUB r1 r6 r0
  BRH EQ .if23806
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -7
.if23806
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23809
  LDI r1 15
.eq23809
  SUB r1 r6 r0
  BRH EQ .if23808
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -8
.if23808
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt23811
  LDI r1 15
.gt23811
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt23812
  LDI r1 15
.lt23812
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or23813
  ADD r8 r0 r1
.or23813
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt23814
  LDI r1 15
.gt23814
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt23815
  LDI r1 15
.lt23815
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or23816
  ADD r8 r0 r1
.or23816
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or23817
  ADD r8 r0 r1
.or23817
  SUB r1 r6 r0
  BRH EQ .if23810
  LDI r1 15
  STR r2 r1
.if23810
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23819
  LDI r1 15
.eq23819
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23820
  LDI r1 15
.eq23820
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23821
  ADD r6 r0 r1
.and23821
  SUB r1 r6 r0
  BRH EQ .if23818
  LOD r2 r1 -4
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -4
  LOD r2 r1 -7
  STR r7 r1
  ADI r7 1
  LOD r2 r1 -8
  STR r7 r1
  ADI r7 1
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -1
  LOD r2 r1 -1
  RSH r1 r1
  STR r9 r1 2
  LDI r1 16
  STR r2 r1 -5
  LDI r1 16
  STR r2 r1 -6
.if23818
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
.while-start23822
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1
  ADD r1 r0 r8
  LOD r2 r1
  ADD r1 r8 r1
  ADD r1 r0 r8
  LOD r2 r1
  ADD r1 r8 r1
  ADD r1 r0 r8
  LOD r2 r1
  ADD r1 r8 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt23824
  LDI r1 15
.lt23824
  SUB r1 r6 r0
  BRH EQ .while-end23823
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt23826
  LDI r1 15
.gt23826
  SUB r1 r6 r0
  BRH EQ .if23825
  LOD r2 r1 -4
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23828
  LDI r1 15
.eq23828
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -4
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq23829
  LDI r1 15
.eq23829
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and23830
  ADD r6 r0 r1
.and23830
  SUB r1 r6 r0
  BRH EQ .if23827
  LDI r1 15
  STR r2 r1 3
.if23827
.if23825
  LOD r2 r1
  ADD r1 r0 r8
  LOD r2 r1 -6
  ADD r1 r8 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 4
  ADD r1 r8 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -5
  RSH r1 r1
  RSH r1 r1
  ADD r1 r0 r8
  LOD r2 r1 -3
  STR r8 r1
  LOD r2 r1 -6
  RSH r1 r1
  RSH r1 r1
  ADD r1 r0 r8
  LOD r2 r1 -4
  STR r8 r1
  LOD r2 r1 -3
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -4
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel23831
  STR r9 r0 -6
  JMP .set-pixel23832
.set-pixel23831
  STR r9 r0 -5
.set-pixel23832
  LOD r2 r1 -7
  STR r2 r1 -3
  LOD r2 r1 -8
  STR r2 r1 -4
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 8
  ADD r1 r8 r1
  STR r2 r1 -2
  ADI r2 4
  JMP .while-start23822
.while-end23823
  STR r9 r0 -3
  ADI r2 5
  JMP .while-start23770
.while-end23771
.done
  HLT