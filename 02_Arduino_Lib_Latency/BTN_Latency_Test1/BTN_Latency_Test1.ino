
int BTN = A0;
int D5 = 5;

void setup() {
  // put your setup code here, to run once:
  pinMode(D5, OUTPUT);
  pinMode(BTN, INPUT);

}

void loop() {
  // put your main code here, to run repeatedly:
  if(digitalRead(BTN) == HIGH) {
    digitalWrite(D5, HIGH);
  }
  else{
    digitalWrite(D5, LOW);
    }
}
