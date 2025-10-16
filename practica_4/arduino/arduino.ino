
#include<WiFi.h>
const char* ssid = "Fastnet-90976";
const char* password = "Yorlet369";
WiFiServer serve(12345);
WiFiClient cliente;

void setup() {
  Serial.begin(115200);
  WiFi.begin(ssid,password);
  while(WiFi.status() != WL_CONNECTED){
    delay(1000);
    Serial.println("Conectandose....");
  }
  Serial.println("Cliente Conectado");
  Serial.println(WiFi.localIP());
  serve.begin();
}


void loop() {
  int r = random(0,100);
  int g = random(0,255);
  int b = random(0,255);
  String colores = String(r)+"-"+String(g)+"-"+String(b);
  //WiFiClient cliente = serve.available();
  if (!cliente || !cliente.connected()){
    cliente = serve.available();
  }

  //if (cliente){
      cliente.println(r);
      Serial.println(colores);
      delay(500);
  //}
}
