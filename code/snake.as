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
.while-start14994
  LOD r2 r1 -2
  SUB r1 r6 r0
  BRH EQ .while-end14995
  STR r9 r0 -2
  LOD r2 r1 -7
  RSH r1 r1
  STR r9 r1 -8
  LOD r2 r1 -8
  RSH r1 r1
  STR r9 r1 -7
  LDI r1 7
  SUB r1 r6 r0
  BRH EQ .set-pixel14996
  STR r9 r0 -6
  JMP .set-pixel14997
.set-pixel14996
  STR r9 r0 -5
.set-pixel14997
  LDI r1 0
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit14999
  SUB r1 r13 r0
  BRH EQ .ctrl_bit15000
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit14999
.ctrl_bit15000
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit15001
  LDI r1 15
.ctrl_bit15001
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15002
  LDI r1 15
.eq15002
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not15003
  LDI r1 15
.not15003
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15004
  ADD r6 r0 r1
.and15004
  SUB r1 r6 r0
  BRH EQ .if14998
  LDI r1 0
  STR r2 r1 -4
.if14998
  LDI r1 2
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit15006
  SUB r1 r13 r0
  BRH EQ .ctrl_bit15007
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit15006
.ctrl_bit15007
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit15008
  LDI r1 15
.ctrl_bit15008
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15009
  LDI r1 15
.eq15009
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not15010
  LDI r1 15
.not15010
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15011
  ADD r6 r0 r1
.and15011
  SUB r1 r6 r0
  BRH EQ .if15005
  LDI r1 2
  STR r2 r1 -4
.if15005
  LDI r1 4
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit15013
  SUB r1 r13 r0
  BRH EQ .ctrl_bit15014
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit15013
.ctrl_bit15014
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit15015
  LDI r1 15
.ctrl_bit15015
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 0
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15016
  LDI r1 15
.eq15016
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not15017
  LDI r1 15
.not15017
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15018
  ADD r6 r0 r1
.and15018
  SUB r1 r6 r0
  BRH EQ .if15012
  LDI r1 4
  STR r2 r1 -4
.if15012
  LDI r1 6
  LOD r9 r10 7
  LDI r11 1
  LDI r12 2
  LDI r13 0
.ctrl_bit15020
  SUB r1 r13 r0
  BRH EQ .ctrl_bit15021
  RSH r10 r10
  SUB r1 r12 r1
  JMP .ctrl_bit15020
.ctrl_bit15021
  AND r11 r10 r10
  LDI r1 7
  SUB r10 r13 r0
  BRH NE .ctrl_bit15022
  LDI r1 15
.ctrl_bit15022
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -3
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15023
  LDI r1 15
.eq15023
  SUB r1 r6 r0
  LDI r1 7
  BRH EQ .not15024
  LDI r1 15
.not15024
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15025
  ADD r6 r0 r1
.and15025
  SUB r1 r6 r0
  BRH EQ .if15019
  LDI r1 6
  STR r2 r1 -4
.if15019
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
  BRH EQ .eq15027
  LDI r1 15
.eq15027
  SUB r1 r6 r0
  BRH EQ .if15026
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  SUB r8 r1 r1
  STR r2 r1 -7
.if15026
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15029
  LDI r1 15
.eq15029
  SUB r1 r6 r0
  BRH EQ .if15028
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  SUB r8 r1 r1
  STR r2 r1 -8
.if15028
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 4
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15031
  LDI r1 15
.eq15031
  SUB r1 r6 r0
  BRH EQ .if15030
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -7
.if15030
  LOD r2 r1 -2
  ADD r1 r0 r8
  LDI r1 6
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15033
  LDI r1 15
.eq15033
  SUB r1 r6 r0
  BRH EQ .if15032
  LOD r2 r1 -8
  ADD r1 r0 r8
  LDI r1 2
  ADD r1 r8 r1
  STR r2 r1 -8
.if15032
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt15035
  LDI r1 15
.gt15035
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt15036
  LDI r1 15
.lt15036
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or15037
  ADD r8 r0 r1
.or15037
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt15038
  LDI r1 15
.gt15038
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 0
  SUB r8 r1 r0
  LDI r1 7
  BRH LT .lt15039
  LDI r1 15
.lt15039
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or15040
  ADD r8 r0 r1
.or15040
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH EQ .or15041
  ADD r8 r0 r1
.or15041
  SUB r1 r6 r0
  BRH EQ .if15034
  LDI r1 15
  STR r2 r1
.if15034
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15043
  LDI r1 15
.eq15043
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -7
  ADD r1 r0 r8
  LOD r2 r1 -5
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15044
  LDI r1 15
.eq15044
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15045
  ADD r6 r0 r1
.and15045
  SUB r1 r6 r0
  BRH EQ .if15042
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
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 -5
.while-start15046
  LOD r2 r1 -5
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt15048
  LDI r1 15
.gt15048
  SUB r1 r6 r0
  BRH EQ .while-end15047
  LOD r2 r1 -5
  ADD r1 r0 r8
  LDI r1 62
  SUB r8 r1 r1
  STR r2 r1 -5
  JMP .while-start15046
.while-end15047
  LOD r9 r1 6
  ADD r1 r1 r1
  LDI r3 0
  XOR r1 r3 r1
  STR r2 r1 -6
.while-start15049
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 62
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt15051
  LDI r1 15
.gt15051
  SUB r1 r6 r0
  BRH EQ .while-end15050
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 62
  SUB r8 r1 r1
  STR r2 r1 -6
  JMP .while-start15049
.while-end15050
.if15042
  LDI r1 0
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -6
  ADI r2 -1
  STR r2 r1 -8
.while-start15052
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
  BRH LT .lt15054
  LDI r1 15
.lt15054
  SUB r1 r6 r0
  BRH EQ .while-end15053
  LOD r2 r1 -6
  ADD r1 r0 r8
  LDI r1 2
  SUB r1 r8 r0
  LDI r1 7
  BRH LT .gt15056
  LDI r1 15
.gt15056
  SUB r1 r6 r0
  BRH EQ .if15055
  LOD r2 r1 -4
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15058
  LDI r1 15
.eq15058
  ADI r2 -1
  STR r2 r1 -8
  LOD r2 r1 -4
  ADD r1 r0 r8
  LOD r2 r1 -7
  SUB r1 r8 r0
  LDI r1 7
  BRH EQ .eq15059
  LDI r1 15
.eq15059
  LOD r2 r8 -8
  ADI r2 1
  SUB r8 r6 r0
  BRH NE .and15060
  ADD r6 r0 r1
.and15060
  SUB r1 r6 r0
  BRH EQ .if15057
  LDI r1 15
  STR r2 r1 3
.if15057
.if15055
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
  BRH EQ .set-pixel15061
  STR r9 r0 -6
  JMP .set-pixel15062
.set-pixel15061
  STR r9 r0 -5
.set-pixel15062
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
  JMP .while-start15052
.while-end15053
  STR r9 r0 -3
  ADI r2 5
  JMP .while-start14994
.while-end14995
.done
  HLT