#include <avr/io.h>

int main(void) {
    // 초기 설정 (방향 설정 등)
    DDRC &= ~0x01;
    DDRD |= 0x20;
    while (1) {
        // 반복할 코드
        if(PINC & 0x01){
          PORTD |= 0x20;
        }
        else {
          PORTD &= ~0x20;
        }
    }
}