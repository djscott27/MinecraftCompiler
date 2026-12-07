  LDI r9 248
  LDI r2 248
  LDI r7 0
  LDI r6 15
  STR r9 r0 5
  STR r9 r0 1
  STR r9 r0 -2
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 19
  STR r9 r1 -1
  LDI r1 3
  STR r9 r1 -1
  LDI r1 15
  STR r9 r1 -1
  LDI r1 18
  STR r9 r1 -1
  LDI r1 5
  STR r9 r1 -1
  STR r9 r0
  LDI r1 0
  STR r9 r1 2
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 15
  STR r7 r1
  ADD r7 r0 r1
  ADI r7 1
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 15
  STR r7 r1
  ADI r7 1
  LDI r1 1
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 3
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 3
  ADI r2 -1
  STR r2 r1 -8
.while-start759
  LOD r2 r1 -2
  SUB r1 r6 r0
  BRH EQ .while-end760
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel761
  STR r9 r0 -6
  JMP .set-pixel762
.set-pixel761
  STR r9 r0 -5
.set-pixel762
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit764
  SUB r1 r13 r0
  BRH EQ .ctrl_bit765
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit764
.ctrl_bit765
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit766
  LDI r1 15
.ctrl_bit766
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq767
  LDI r1 15
.eq767
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not768
  LDI r1 15
.not768
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and769
  ADD r6 r0 r1
.and769
  SUB r1 r6 r0
  BRH EQ .if763
  LDI r1 0
  STR r2 r1 -4
.if763
  LDI r1 1
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit771
  SUB r1 r13 r0
  BRH EQ .ctrl_bit772
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit771
.ctrl_bit772
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit773
  LDI r1 15
.ctrl_bit773
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 3
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq774
  LDI r1 15
.eq774
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not775
  LDI r1 15
.not775
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and776
  ADD r6 r0 r1
.and776
  SUB r1 r6 r0
  BRH EQ .if770
  LDI r1 1
  STR r2 r1 -4
.if770
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit778
  SUB r1 r13 r0
  BRH EQ .ctrl_bit779
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit778
.ctrl_bit779
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit780
  LDI r1 15
.ctrl_bit780
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq781
  LDI r1 15
.eq781
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not782
  LDI r1 15
.not782
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and783
  ADD r6 r0 r1
.and783
  SUB r1 r6 r0
  BRH EQ .if777
  LDI r1 2
  STR r2 r1 -4
.if777
  LDI r1 3
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit785
  SUB r1 r13 r0
  BRH EQ .ctrl_bit786
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit785
.ctrl_bit786
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit787
  LDI r1 15
.ctrl_bit787
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq788
  LDI r1 15
.eq788
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not789
  LDI r1 15
.not789
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and790
  ADD r6 r0 r1
.and790
  SUB r1 r6 r0
  BRH EQ .if784
  LDI r1 3
  STR r2 r1 -4
.if784
  LOD r2 r1 -5
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -4
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq792
  LDI r1 15
.eq792
  SUB r1 r6 r0
  BRH EQ .if791
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  STR r2 r1 -7
.if791
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq794
  LDI r1 15
.eq794
  SUB r1 r6 r0
  BRH EQ .if793
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  STR r2 r1 -8
.if793
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq796
  LDI r1 15
.eq796
  SUB r1 r6 r0
  BRH EQ .if795
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 -7
.if795
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 3
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq798
  LDI r1 15
.eq798
  SUB r1 r6 r0
  BRH EQ .if797
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 -8
.if797
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -5
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -5
  ADI r2 -1
  STR r2 r1 -8
.while-start799
  LOD r2 r1 -6
  ADD r1 r0 r8
  LOD r2 r1
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt801
  LDI r1 15
.lt801
  SUB r1 r6 r0
  BRH EQ .while-end800
  LOD r2 r1 -5
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt803
  LDI r1 15
.gt803
  SUB r1 r6 r0
  BRH EQ .if802
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq805
  LDI r1 15
.eq805
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq806
  LDI r1 15
.eq806
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and807
  ADD r6 r0 r1
.and807
  SUB r1 r6 r0
  BRH EQ .if804
  LDI r1 15
  STR r2 r1 4
.if804
.if802
  LOD r2 r1 1
  ADD r1 r0 r8
  LOD r2 r1 -5
  ADD r1 r8 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -5
  ADD r1 r0 r8
  LOD r2 r1 -3
  STR r8 r1
  LOD r2 r1 -6
  ADD r1 r0 r8
  LOD r2 r1 -4
  STR r8 r1
  LOD r2 r1 -7
  STR r2 r1 -3
  LOD r2 r1 -8
  STR r2 r1 -4
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 -2
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -1
  ADI r2 4
  JMP .while-start799
.while-end800
  LOD r2 r1 -3
  STR r9 r1 -8
  LOD r2 r1 -4
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel808
  STR r9 r0 -6
  JMP .set-pixel809
.set-pixel808
  STR r9 r0 -5
.set-pixel809
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt811
  LDI r1 15
.gt811
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt812
  LDI r1 15
.lt812
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or813
  ADD r8 r0 r1
.or813
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt814
  LDI r1 15
.gt814
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt815
  LDI r1 15
.lt815
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or816
  ADD r8 r0 r1
.or816
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or817
  ADD r8 r0 r1
.or817
  SUB r1 r6 r0
  BRH EQ .if810
  LDI r1 15
  STR r2 r1 4
.if810
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq820
  LDI r1 15
.eq820
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq821
  LDI r1 15
.eq821
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and822
  ADD r6 r0 r1
.and822
  SUB r1 r6 r0
  BRH EQ .ifelse819
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1
  LOD r2 r1 -7
  STR r7 r1
  ADI r7 1
  LOD r2 r1 -8
  STR r7 r1
  ADI r7 1
  LOD r2 r1 3
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 3
  LOD r2 r1 3
  STR r9 r1 2
  LOD r9 r1 6
  STR r2 r1 -1
.while-start823
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt825
  LDI r1 15
.gt825
  SUB r1 r6 r0
  BRH EQ .while-end824
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 31
  SUB r8 r1 r1
  STR r2 r1 -1
  JMP .while-start823
.while-end824
  LOD r9 r1 6
  STR r2 r1 -2
.while-start826
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt828
  LDI r1 15
.gt828
  SUB r1 r6 r0
  BRH EQ .while-end827
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 31
  SUB r8 r1 r1
  STR r2 r1 -2
  JMP .while-start826
.while-end827
  JMP .ifelse818
.ifelse819
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel829
  STR r9 r0 -6
  JMP .set-pixel830
.set-pixel829
  STR r9 r0 -5
.set-pixel830
.ifelse818
  STR r9 r0 -3
  ADI r2 6
  JMP .while-start759
.while-end760
.done
  HLT