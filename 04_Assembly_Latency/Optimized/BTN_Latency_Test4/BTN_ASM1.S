#define __SFR_OFFSET 0
#include <avr/io.h>

    .global main
main:
    cbi DDRC, 0
    sbi DDRD, 5
off_wait:              ; LED 꺼진 상태: 눌림만 감시
    sbis PINC, 0
    rjmp off_wait      ; 안 눌렸으면 계속 감시
    sbi PORTD, 5       ; 눌림 → 켜기
on_wait:               ; LED 켜진 상태: 떼짐만 감시
    sbic PINC, 0
    rjmp on_wait       ; 아직 눌려 있으면 계속 감시
    cbi PORTD, 5       ; 떼짐 → 끄기
    rjmp off_wait