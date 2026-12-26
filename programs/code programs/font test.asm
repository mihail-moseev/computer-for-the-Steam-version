inc a
st a, 0x7e
ldi b, loop
ldi c, start_loop
ldi d, 0x7c
start_loop:
  ldi a, " "
  loop:
    st a, d
    inc a
    jnz b
  jmp c
