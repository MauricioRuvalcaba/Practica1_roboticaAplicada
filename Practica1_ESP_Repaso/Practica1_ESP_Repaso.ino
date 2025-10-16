#include "BluetoothSerial.h"
#include<DHT.h>
#define pin 4

BluetoothSerial conexion;

#define DHTYPE DHT11

DHT dht(pin,DHTYPE);

String cad = "";

void setup() {
  // put your setup code here, to run once:
   
   Serial.begin(115200);
   dht.begin();
   conexion.begin("ESPmau");

}

void loop() {
  // put your main code here, to run repeatedly:

  delay(2000);
  float h =  dht.readHumidity();
  float t =  dht.readTemperature();
  float tf =  dht.readTemperature(true);



  /*Serial.println(h);
  Serial.println(" Temperatura en °C:  ");
  Serial.println(t);
  Serial.println(" °C ");
  Serial.println("Temperatura en °F: ");
  Serial.println(tf);
  Serial.println(" °F ");*/



  cad = String(h)+"-"+String(t)+"-"+String(tf);
  conexion.println(cad);
  Serial.println(cad);
  delay(500);


}
