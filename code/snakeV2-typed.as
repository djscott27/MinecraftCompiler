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
.while-start32574
  LDI r1 7
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32575
  STR r9 r0 1
  LOD r2 r1 -8
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  RSH r1 r1
  STR r9 r1 2
  LDI r1 20
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 30
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 64
  ADI r2 -1
  STR r2 r1 -8
.while-start32576
  LOD r2 r1 -6
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32577
  LDI r1 14
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32579
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32580
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32579
.ctrl_bit32580
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32581
  LDI r1 15
.ctrl_bit32581
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32578
  LDI r1 15
  STR r2 r1 -6
.if32578
  LOD r2 r1 -7
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  LOD r2 r8 -8
  ADI r2 1
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  RSH r8 r8
  RSH r1 r1
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32584
  LDI r1 15
.eq32584
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32585
  LDI r1 15
.gt32585
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32586
  ADD r6 r0 r1
.and32586
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .ifelse32583
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 64
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt32588
  LDI r1 15
.lt32588
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32587
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32589
  STR r9 r0 -6
  JMP .set-pixel32590
.set-pixel32589
  STR r9 r0 -5
.set-pixel32590
.if32587
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1 -8
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel32591
  STR r9 r0 -6
  JMP .set-pixel32592
.set-pixel32591
  STR r9 r0 -5
.set-pixel32592
  JMP .ifelse32582
.ifelse32583
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 -7
.while-start32593
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32595
  LDI r1 15
.gt32595
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32594
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 64
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1 -7
  JMP .while-start32593
.while-end32594
  LDI r1 64
  STR r2 r1 -8
.ifelse32582
  STR r9 r0 -3
  LDI r1 2
  ADD r1 r0 r8
  LOD r2 r1 -5
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  STR r2 r1 -5
  LOD r2 r1 -5
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32597
  LDI r1 15
.eq32597
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32596
  LDI r1 67
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 75
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 3
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 155
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 27
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 123
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 147
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 43
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  STR r9 r0
.if32596
  LOD r2 r1 -5
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 4
  ADD r1 r0 r8
  LOD r2 r1 -3
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  LDI r3 0
  LDI r4 0
  LDI r11 2
.mult32599
  SUB r8 r4 r0
  BRH EQ .mult32600
  ADD r3 r1 r3
  SUB r8 r11 r8
  JMP .mult32599
.mult32600
  ADD r3 r0 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32601
  LDI r1 15
.eq32601
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32598
  STR r9 r0 1
  STR r9 r0
  LDI r1 0
  STR r2 r1 -5
.if32598
  JMP .while-start32576
.while-end32577
  STR r9 r0 -2
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
  STR r9 r0 1
  LDI r1 155
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 27
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 123
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 147
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  LDI r1 43
  LDI r15 7
  AND r1 r15 r15
  ADI r15 -3
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  RSH r1 r1
  STR r9 r1 -1
  STR r9 r0
  LDI r1 0
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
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
  ADD r1 r1 r1
  ADD r1 r1 r1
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
.while-start32602
  LOD r2 r1 -2
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32603
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel32604
  STR r9 r0 -6
  JMP .set-pixel32605
.set-pixel32604
  STR r9 r0 -5
.set-pixel32605
  LOD r2 r1 -4
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32607
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32608
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32607
.ctrl_bit32608
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32609
  LDI r1 15
.ctrl_bit32609
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32610
  LDI r1 15
.eq32610
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32611
  LDI r1 15
.not32611
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32612
  ADD r6 r0 r1
.and32612
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32606
  LDI r1 0
  STR r2 r1 -3
.if32606
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32614
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32615
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32614
.ctrl_bit32615
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32616
  LDI r1 15
.ctrl_bit32616
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32617
  LDI r1 15
.eq32617
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32618
  LDI r1 15
.not32618
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32619
  ADD r6 r0 r1
.and32619
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32613
  LDI r1 2
  STR r2 r1 -3
.if32613
  LDI r1 4
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32621
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32622
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32621
.ctrl_bit32622
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32623
  LDI r1 15
.ctrl_bit32623
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32624
  LDI r1 15
.eq32624
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32625
  LDI r1 15
.not32625
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32626
  ADD r6 r0 r1
.and32626
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32620
  LDI r1 4
  STR r2 r1 -3
.if32620
  LDI r1 6
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32628
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32629
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32628
.ctrl_bit32629
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32630
  LDI r1 15
.ctrl_bit32630
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32631
  LDI r1 15
.eq32631
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32632
  LDI r1 15
.not32632
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32633
  ADD r6 r0 r1
.and32633
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32627
  LDI r1 6
  STR r2 r1 -3
.if32627
  LOD r2 r1 -4
  LDI r15 3
  AND r1 r15 r15
  ADI r15 -1
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  RSH r1 r1
  LDI r15 3
  AND r8 r15 r15
  ADI r15 -1
  BRH NE .error
  ADD r1 r0 r3
  ADD r8 r0 r1
  RSH r1 r1
  RSH r1 r1
  ADD r1 r3 r1
  ADD r1 r1 r1
  ADD r1 r1 r1
  LDI r3 1
  XOR r1 r3 r1
  LDI r15 3
  AND r1 r15 r15
  ADI r15 -1
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32635
  LDI r1 15
.eq32635
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32634
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1 -7
.if32634
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32637
  LDI r1 15
.eq32637
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32636
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1 -8
.if32636
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32639
  LDI r1 15
.eq32639
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32638
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  STR r2 r1 -7
.if32638
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32641
  LDI r1 15
.eq32641
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32640
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  STR r2 r1 -8
.if32640
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32644
  LDI r1 15
.gt32644
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32645
  LDI r1 15
.gt32645
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or32646
  ADD r8 r0 r1
.or32646
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .ifelse32643
  LDI r1 15
  STR r2 r1 1
  JMP .ifelse32642
.ifelse32643
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32647
  LDI r1 15
.eq32647
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32648
  LDI r1 15
.eq32648
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32649
  ADD r6 r0 r1
.and32649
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
.while-start32650
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 2
  ADD r1 r0 r8
  LOD r2 r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt32652
  LDI r1 15
.lt32652
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32651
  LOD r2 r1 2
  ADD r1 r0 r8
  LOD r2 r1 -6
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  RSH r1 r1
  LDI r15 3
  AND r8 r15 r15
  ADI r15 -1
  BRH NE .error
  ADD r1 r0 r3
  ADD r8 r0 r1
  RSH r1 r1
  RSH r1 r1
  ADD r1 r3 r1
  ADD r1 r1 r1
  ADD r1 r1 r1
  LDI r3 1
  XOR r1 r3 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  RSH r1 r1
  LDI r15 3
  AND r8 r15 r15
  ADI r15 -1
  BRH NE .error
  ADD r1 r0 r3
  ADD r8 r0 r1
  RSH r1 r1
  RSH r1 r1
  ADD r1 r3 r1
  ADD r1 r1 r1
  ADD r1 r1 r1
  LDI r3 1
  XOR r1 r3 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  LDI r15 3
  AND r1 r15 r15
  ADI r15 -1
  BRH NE .error
  RSH r1 r1
  RSH r1 r1
  LOD r1 r1
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  LDI r15 3
  AND r1 r15 r15
  ADI r15 -1
  BRH NE .error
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
  LOD r2 r1 -7
  STR r2 r1 -3
  LOD r2 r1 -8
  STR r2 r1 -4
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 4
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  STR r2 r1 -2
  ADI r2 4
  JMP .while-start32650
.while-end32651
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32654
  LDI r1 15
.not32654
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32653
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32655
  STR r9 r0 -6
  JMP .set-pixel32656
.set-pixel32655
  STR r9 r0 -5
.set-pixel32656
.if32653
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 -4
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  RSH r8 r8
  RSH r1 r1
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32658
  LDI r1 15
.eq32658
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32659
  LDI r1 15
.not32659
  SUB r8 r6 r0
  BRH NE .and32660
  ADD r6 r0 r1
.and32660
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32657
  LDI r1 15
  STR r2 r1 5
.if32657
  LOD r2 r1 -3
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -4
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel32661
  STR r9 r0 -6
  JMP .set-pixel32662
.set-pixel32661
  STR r9 r0 -5
.set-pixel32662
  LOD r2 r1 -5
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32663
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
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
  LDI r1 2
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  ADD r1 r8 r1
  STR r2 r1 4
  LOD r2 r1 4
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  RSH r1 r1
  STR r9 r1 2
  LDI r1 7
  ADI r2 -1
  STR r2 r1 -8
.while-start32664
  LOD r2 r1 -8
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32665
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 1
.while-start32666
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32668
  LDI r1 15
.gt32668
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32667
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 64
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1 1
  JMP .while-start32666
.while-end32667
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1
.while-start32669
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32671
  LDI r1 15
.gt32671
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32670
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 64
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  SUB r8 r1 r1
  STR r2 r1
  JMP .while-start32669
.while-end32670
  LOD r2 r1 1
  ADD r1 r0 r8
  LOD r2 r1
  LDI r15 1
  AND r1 r15 r0
  BRH NE .error
  LDI r15 1
  AND r8 r15 r0
  BRH NE .error
  RSH r8 r8
  RSH r1 r1
  STR r9 r8 -8
  STR r9 r1 -7
  LOD r9 r1 -4
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32672
  LDI r1 15
.eq32672
  STR r2 r1 -8
  JMP .while-start32664
.while-end32665
  ADI r2 1
.if32663
  ADI r2 4
.ifelse32642
  STR r9 r0 -3
  ADI r2 3
  JMP .while-start32602
.while-end32603
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32673
  STR r9 r0 -6
  JMP .set-pixel32674
.set-pixel32673
  STR r9 r0 -5
.set-pixel32674
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32676
  LDI r1 15
.gt32676
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32675
  LOD r2 r1 -3
  STR r2 r1 4
.if32675
  ADI r2 12
  JMP .while-start32574
.while-end32575
  JMP .done
.error
  STR r9 r0 1
  LDI r14 247
  LDI r1 5
  STR r14 r1
  LDI r1 18
  STR r14 r1
  STR r14 r1
  STR r9 r0
.done
  HLT