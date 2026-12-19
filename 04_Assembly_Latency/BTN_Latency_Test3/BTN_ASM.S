#define __SFR_OFFSET 0
#include <avr/io.h>

    .global main
main:
    cbi DDRC, 0        ; PC0(A0) 입력
    sbi DDRD, 5        ; PD5(D5) 출력
loop:
    sbis PINC, 0       ; PC0이 1이면 다음 줄 건너뜀
    rjmp off
    sbi PORTD, 5       ; LED 켜기
    rjmp loop
off:
    cbi PORTD, 5       ; LED 끄기
    rjmp loop