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
.while-start32572
  LDI r1 7
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32573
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
.while-start32574
  LOD r2 r1 -6
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32575
  LDI r1 14
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32577
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32578
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32577
.ctrl_bit32578
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32579
  LDI r1 15
.ctrl_bit32579
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32576
  LDI r1 15
  STR r2 r1 -6
.if32576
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
  BRH EQ .eq32582
  LDI r1 15
.eq32582
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32583
  LDI r1 15
.gt32583
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32584
  ADD r6 r0 r1
.and32584
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .ifelse32581
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 64
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt32586
  LDI r1 15
.lt32586
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32585
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32587
  STR r9 r0 -6
  JMP .set-pixel32588
.set-pixel32587
  STR r9 r0 -5
.set-pixel32588
.if32585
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
  BRH EQ .set-pixel32589
  STR r9 r0 -6
  JMP .set-pixel32590
.set-pixel32589
  STR r9 r0 -5
.set-pixel32590
  JMP .ifelse32580
.ifelse32581
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 -7
.while-start32591
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32593
  LDI r1 15
.gt32593
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32592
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
  JMP .while-start32591
.while-end32592
  LDI r1 64
  STR r2 r1 -8
.ifelse32580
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
  BRH EQ .eq32595
  LDI r1 15
.eq32595
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32594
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
.if32594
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
.mult32597
  SUB r8 r4 r0
  BRH EQ .mult32598
  ADD r3 r1 r3
  SUB r8 r11 r8
  JMP .mult32597
.mult32598
  ADD r3 r0 r1
  LOD r2 r8 -8
  ADI r2 1
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32599
  LDI r1 15
.eq32599
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32596
  STR r9 r0 1
  STR r9 r0
  LDI r1 0
  STR r2 r1 -5
.if32596
  JMP .while-start32574
.while-end32575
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
.while-start32600
  LOD r2 r1 -2
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32601
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel32602
  STR r9 r0 -6
  JMP .set-pixel32603
.set-pixel32602
  STR r9 r0 -5
.set-pixel32603
  LOD r2 r1 -4
  ADI r2 -1
  STR r2 r1 -8
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32605
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32606
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32605
.ctrl_bit32606
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32607
  LDI r1 15
.ctrl_bit32607
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32608
  LDI r1 15
.eq32608
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32609
  LDI r1 15
.not32609
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32610
  ADD r6 r0 r1
.and32610
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32604
  LDI r1 0
  STR r2 r1 -3
.if32604
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32612
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32613
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32612
.ctrl_bit32613
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32614
  LDI r1 15
.ctrl_bit32614
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32615
  LDI r1 15
.eq32615
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32616
  LDI r1 15
.not32616
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32617
  ADD r6 r0 r1
.and32617
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32611
  LDI r1 2
  STR r2 r1 -3
.if32611
  LDI r1 4
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32619
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32620
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32619
.ctrl_bit32620
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32621
  LDI r1 15
.ctrl_bit32621
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32622
  LDI r1 15
.eq32622
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32623
  LDI r1 15
.not32623
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32624
  ADD r6 r0 r1
.and32624
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32618
  LDI r1 4
  STR r2 r1 -3
.if32618
  LDI r1 6
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit32626
  SUB r1 r13 r0
  BRH EQ .ctrl_bit32627
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit32626
.ctrl_bit32627
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit32628
  LDI r1 15
.ctrl_bit32628
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32629
  LDI r1 15
.eq32629
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32630
  LDI r1 15
.not32630
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32631
  ADD r6 r0 r1
.and32631
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32625
  LDI r1 6
  STR r2 r1 -3
.if32625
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
  BRH EQ .eq32633
  LDI r1 15
.eq32633
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32632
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
.if32632
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 2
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
.if32634
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 4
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
.if32636
  LOD r2 r1 -1
  ADD r1 r0 r8
  LDI r1 6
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
.if32638
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32642
  LDI r1 15
.gt32642
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32643
  LDI r1 15
.gt32643
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or32644
  ADD r8 r0 r1
.or32644
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .ifelse32641
  LDI r1 15
  STR r2 r1 1
  JMP .ifelse32640
.ifelse32641
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32645
  LDI r1 15
.eq32645
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq32646
  LDI r1 15
.eq32646
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and32647
  ADD r6 r0 r1
.and32647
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
.while-start32648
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
  BRH LT .lt32650
  LDI r1 15
.lt32650
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32649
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
  JMP .while-start32648
.while-end32649
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32652
  LDI r1 15
.not32652
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32651
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32653
  STR r9 r0 -6
  JMP .set-pixel32654
.set-pixel32653
  STR r9 r0 -5
.set-pixel32654
.if32651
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
  BRH EQ .eq32656
  LDI r1 15
.eq32656
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not32657
  LDI r1 15
.not32657
  SUB r8 r6 r0
  BRH NE .and32658
  ADD r6 r0 r1
.and32658
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32655
  LDI r1 15
  STR r2 r1 5
.if32655
  LOD r2 r1 -3
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -4
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel32659
  STR r9 r0 -6
  JMP .set-pixel32660
.set-pixel32659
  STR r9 r0 -5
.set-pixel32660
  LOD r2 r1 -5
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32661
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
.while-start32662
  LOD r2 r1 -8
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32663
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 1
.while-start32664
  LOD r2 r1 1
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32666
  LDI r1 15
.gt32666
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32665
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
  JMP .while-start32664
.while-end32665
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1
.while-start32667
  LOD r2 r1
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32669
  LDI r1 15
.gt32669
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .while-end32668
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
  JMP .while-start32667
.while-end32668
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
  BRH EQ .eq32670
  LDI r1 15
.eq32670
  STR r2 r1 -8
  JMP .while-start32662
.while-end32663
  ADI r2 1
.if32661
  ADI r2 4
.ifelse32640
  STR r9 r0 -3
  ADI r2 3
  JMP .while-start32600
.while-end32601
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 15
  SUB r1 r6 r0
  BRH EQ .set-pixel32671
  STR r9 r0 -6
  JMP .set-pixel32672
.set-pixel32671
  STR r9 r0 -5
.set-pixel32672
  LOD r2 r1 -3
  ADD r1 r0 r8
  LOD r2 r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt32674
  LDI r1 15
.gt32674
  LDI r15 247
  AND r1 r15 r15
  ADI r15 -7
  BRH NE .error
  SUB r1 r6 r0
  BRH EQ .if32673
  LOD r2 r1 -3
  STR r2 r1 4
.if32673
  ADI r2 12
  JMP .while-start32572
.while-end32573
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