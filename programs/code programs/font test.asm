ldi b, loop
ldi c, start_loop
ldi d, 0x7a
start_loop:
  ldi a, " "
  loop:
    st a, d
    inc a
    jnz b
  jmp c
