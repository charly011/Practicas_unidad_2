import processing.net.*;

Client cliente;
BufferedReader leer;
String dato = "";
int r = 255;
int g = 255;
int b = 255;


void setup(){
  size(400,100);
  try{
    cliente = new Client(this,"192.168.101.11",12345);
    //leer = new BufferedReader(new InputStreamReader(socket.getInputStream()));
    println("Conectado a la ESP32");
  }catch(Exception e){
    println("Error por pendejo");
  }
}

void draw(){
  background(255);
  textSize(35);
  fill(0,0,0);
  text(dato,15,35);
  if(cliente.available()>0){
    String mens = cliente.readStringUntil('\n');
      if(mens != null){
        dato = mens.trim();
        String []d = dato.split("-");
        println(d[0]);
        println(d[1]);
        println(d[2]);
      /*  r = int(d[0]);
        g = int(d[1]);
        b = int(d[2]);*/
        //dato = "";
    }
  }
}
