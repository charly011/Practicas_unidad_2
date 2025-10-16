//192.168.16.100

//import java.net.*;
//import java.io.*;
import processing.net.*;

Client cliente;
BufferedReader leer;
String dato = "";
int r = 255;
int g = 255;
int b = 255;
ArrayList<Float> gra = new ArrayList<Float>();


void setup(){
  size(800,400);
  try{
    cliente = new Client(this,"192.168.16.100",12345);
    //leer = new BufferedReader(new InputStreamReader(socket.getInputStream()));
    println("Conectado a la ESP32");
  }catch(Exception e){
    println("Error por pendejo");
  }
}

void draw(){
  int ancho = 50;
  int espacio = 50;
  int base = 300;
  int x = 0;
  
  background(255);
  textSize(35);
  fill(0,0,0);
  textAlign(CENTER);
  text("Grafica mamamola",200,45);
  
  if(cliente.available()>0){
    String mens = cliente.readStringUntil('\n');
      if(mens != null){
        dato = mens.trim();
        gra.add(float(dato));
        if (gra.size() > 50){
          gra.remove(0);
    
        }
       /* String []d = dato.split("-");
        println(d[0]);
        println(d[1]);
        println(d[2]);
        r = int(d[0]);
        g = int(d[1]);
        b = int(d[2]);*/
        //dato = "";
    }
  }
    for(int i=0; i <gra.size(); i++){
      float y = gra.get(i);
      
      stroke(255);
      fill(0, 255, 0);
      rect(x, base - y, ancho, y);
  
      fill(0);
      textSize(20);
      textAlign(CENTER);
      text(nf(y, 0, 1), x + ancho / 2, base - y - 10);
  
      x += espacio;
    }
 }
