  LDI r9 248
  LDI r2 248
  LDI r7 0
  LDI r6 15
  STR r9 r0 5
  STR r9 r0 1
  STR r9 r0 -2
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
.while-start762
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .while-end763
  STR r9 r0 1
  LOD r2 r1 -8
  STR r9 r1 2
  LDI r1 10
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 15
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 32
  ADI r2 -1
  STR r2 r1 -8
.while-start764
  LOD r2 r1 -6
  SUB r1 r6 r0
  BRH EQ .while-end765
  LDI r1 7
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit767
  SUB r1 r13 r0
  BRH EQ .ctrl_bit768
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit767
.ctrl_bit768
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit769
  LDI r1 15
.ctrl_bit769
  SUB r1 r6 r0
  BRH EQ .if766
  LDI r1 15
  STR r2 r1 -6
.if766
  LOD r2 r1 -7
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  LOD r2 r8 -8
  ADI r2 1
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq772
  LDI r1 15
.eq772
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt773
  LDI r1 15
.gt773
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and774
  ADD r6 r0 r1
.and774
  SUB r1 r6 r0
  BRH EQ .ifelse771
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 32
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt776
  LDI r1 15
.lt776
  SUB r1 r6 r0
  BRH EQ .if775
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel777
  STR r9 r0 -6
  JMP .set-pixel778
.set-pixel777
  STR r9 r0 -5
.set-pixel778
.if775
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  STR r2 r1 -8
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel779
  STR r9 r0 -6
  JMP .set-pixel780
.set-pixel779
  STR r9 r0 -5
.set-pixel780
  JMP .ifelse770
.ifelse771
  LOD r9 r1 6
  STR r2 r1 -7
.while-start781
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt783
  LDI r1 15
.gt783
  SUB r1 r6 r0
  BRH EQ .while-end782
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 32
  SUB r8 r1 r1
  STR r2 r1 -7
  JMP .while-start781
.while-end782
  LDI r1 32
  STR r2 r1 -8
.ifelse770
  STR r9 r0 -3
  LDI r1 1
  ADD r1 r0 r8
  LOD r2 r1 -5
  ADD r1 r8 r1
  STR r2 r1 -5
  LOD r2 r1 -5
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq785
  LDI r1 15
.eq785
  SUB r1 r6 r0
  BRH EQ .if784
  LDI r1 8
  STR r9 r1 -1
  LDI r1 9
  STR r9 r1 -1
  LDI r1 0
  STR r9 r1 -1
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
.if784
  LOD r2 r1 -5
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 2
  ADD r1 r0 r8
  LOD r2 r1 -3
  LDI r3 0
  LDI r4 0
  LDI r11 1
.mult787
  SUB r8 r4 r0
  BRH EQ .mult788
  ADD r3 r1 r3
  SUB r8 r11 r8
  JMP .mult787
.mult788
  ADD r3 r0 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq789
  LDI r1 15
.eq789
  SUB r1 r6 r0
  BRH EQ .if786
  STR r9 r0 1
  STR r9 r0
  LDI r1 0
  STR r2 r1 -5
.if786
  JMP .while-start764
.while-end765
  STR r9 r0 -2
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  STR r9 r0 1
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
.while-start790
  LOD r2 r1 -2
  SUB r1 r6 r0
  BRH EQ .while-end791
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel792
  STR r9 r0 -6
  JMP .set-pixel793
.set-pixel792
  STR r9 r0 -5
.set-pixel793
  LOD r2 r1 -4
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit795
  SUB r1 r13 r0
  BRH EQ .ctrl_bit796
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit795
.ctrl_bit796
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit797
  LDI r1 15
.ctrl_bit797
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq798
  LDI r1 15
.eq798
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not799
  LDI r1 15
.not799
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and800
  ADD r6 r0 r1
.and800
  SUB r1 r6 r0
  BRH EQ .if794
  LDI r1 0
  STR r2 r1 -3
.if794
  LDI r1 1
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit802
  SUB r1 r13 r0
  BRH EQ .ctrl_bit803
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit802
.ctrl_bit803
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit804
  LDI r1 15
.ctrl_bit804
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 3
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq805
  LDI r1 15
.eq805
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not806
  LDI r1 15
.not806
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and807
  ADD r6 r0 r1
.and807
  SUB r1 r6 r0
  BRH EQ .if801
  LDI r1 1
  STR r2 r1 -3
.if801
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit809
  SUB r1 r13 r0
  BRH EQ .ctrl_bit810
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit809
.ctrl_bit810
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit811
  LDI r1 15
.ctrl_bit811
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq812
  LDI r1 15
.eq812
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not813
  LDI r1 15
.not813
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and814
  ADD r6 r0 r1
.and814
  SUB r1 r6 r0
  BRH EQ .if808
  LDI r1 2
  STR r2 r1 -3
.if808
  LDI r1 3
  LOD r9 r10 7
  LDI r11 1
  LDI r12 1
  LDI r13 0
.ctrl_bit816
  SUB r1 r13 r0
  BRH EQ .ctrl_bit817
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit816
.ctrl_bit817
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit818
  LDI r1 15
.ctrl_bit818
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq819
  LDI r1 15
.eq819
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not820
  LDI r1 15
.not820
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and821
  ADD r6 r0 r1
.and821
  SUB r1 r6 r0
  BRH EQ .if815
  LDI r1 3
  STR r2 r1 -3
.if815
  LOD r2 r1 -4
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r0 r3
  ADD r8 r0 r1
  ADD r1 r3 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq823
  LDI r1 15
.eq823
  SUB r1 r6 r0
  BRH EQ .if822
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  STR r2 r1 -7
.if822
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq825
  LDI r1 15
.eq825
  SUB r1 r6 r0
  BRH EQ .if824
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  SUB r8 r1 r1
  STR r2 r1 -8
.if824
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq827
  LDI r1 15
.eq827
  SUB r1 r6 r0
  BRH EQ .if826
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 -7
.if826
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 3
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq829
  LDI r1 15
.eq829
  SUB r1 r6 r0
  BRH EQ .if828
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 -8
.if828
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt832
  LDI r1 15
.gt832
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt833
  LDI r1 15
.gt833
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or834
  ADD r8 r0 r1
.or834
  SUB r1 r6 r0
  BRH EQ .ifelse831
  LDI r1 15
  STR r2 r1 1
  JMP .ifelse830
.ifelse831
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq835
  LDI r1 15
.eq835
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq836
  LDI r1 15
.eq836
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and837
  ADD r6 r0 r1
.and837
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
.while-start838
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 2
  ADD r1 r0 r8
  LOD r2 r1 2
  ADD r1 r8 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt840
  LDI r1 15
.lt840
  SUB r1 r6 r0
  BRH EQ .while-end839
  LOD r2 r1 2
  ADD r1 r0 r8
  LOD r2 r1 -6
  ADD r1 r0 r3
  ADD r8 r0 r1
  ADD r1 r3 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r0 r3
  ADD r8 r0 r1
  ADD r1 r3 r1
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
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -2
  ADI r2 4
  JMP .while-start838
.while-end839
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not842
  LDI r1 15
.not842
  SUB r1 r6 r0
  BRH EQ .if841
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel843
  STR r9 r0 -6
  JMP .set-pixel844
.set-pixel843
  STR r9 r0 -5
.set-pixel844
.if841
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -4
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq846
  LDI r1 15
.eq846
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not847
  LDI r1 15
.not847
  SUB r8 r6 r0
  BRH NE .and848
  ADD r6 r0 r1
.and848
  SUB r1 r6 r0
  BRH EQ .if845
  LDI r1 15
  STR r2 r1 5
.if845
  LOD r2 r1 -3
  STR r9 r1 -8
  LOD r2 r1 -4
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel849
  STR r9 r0 -6
  JMP .set-pixel850
.set-pixel849
  STR r9 r0 -5
.set-pixel850
  LOD r2 r1 -5
  SUB r1 r6 r0
  BRH EQ .if851
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 1
  LOD r2 r1 -7
  STR r7 r1
  ADI r7 1
  LOD r2 r1 -8
  STR r7 r1
  ADI r7 1
  LOD r2 r1 4
  ADD r1 r0 r8
  LDI r1 1
  ADD r1 r8 r1
  STR r2 r1 4
  LOD r2 r1 4
  STR r9 r1 2
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
.while-start852
  LOD r2 r1 -8
  SUB r1 r6 r0
  BRH EQ .while-end853
  LOD r9 r1 6
  STR r2 r1 1
.while-start854
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt856
  LDI r1 15
.gt856
  SUB r1 r6 r0
  BRH EQ .while-end855
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 32
  SUB r8 r1 r1
  STR r2 r1 1
  JMP .while-start854
.while-end855
  LOD r9 r1 6
  STR r2 r1
.while-start857
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 31
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt859
  LDI r1 15
.gt859
  SUB r1 r6 r0
  BRH EQ .while-end858
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 32
  SUB r8 r1 r1
  STR r2 r1
  JMP .while-start857
.while-end858
  LOD r2 r1 1
  ADD r1 r0 r8
  LOD r2 r1
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r0 r8
  LDI r1 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq860
  LDI r1 15
.eq860
  STR r2 r1 -8
  JMP .while-start852
.while-end853
  ADI r2 1
.if851
  ADI r2 4
.ifelse830
  STR r9 r0 -3
  ADI r2 3
  JMP .while-start790
.while-end791
  LOD r2 r1 -7
  STR r9 r1 -8
  LOD r2 r1 -8
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel861
  STR r9 r0 -6
  JMP .set-pixel862
.set-pixel861
  STR r9 r0 -5
.set-pixel862
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt864
  LDI r1 15
.gt864
  SUB r1 r6 r0
  BRH EQ .if863
  LOD r2 r1 -3
  STR r2 r1 4
.if863
  ADI r2 12
  JMP .while-start762
.while-end763
.done
  HLT