ldi b, 0b01000100
st b, 0x7e
ldi b, 1 ;начинаем с 1
loop:
  add a, b ;следующее число - сумма двух предыдущих
  adc c, d
  jc end ;если есть переполнение, останавливаемся
  st a, 0x7a
  st c, 0x7b
  st a, 0x78 ;выводим число
  st c, 0x79
  ;то же самое, но для других регистров
  add b, a
  adc d, c
  jc end
  st b, 0x7a
  st d, 0x7b
  st b, 0x78 ;выводим число
  st d, 0x79
  jmp loop ;повторяем
end:
  hlt ;конец
