import processing.serial.*;
String dato = "";
ArrayList<Float> datos = new ArrayList<Float>();
Serial puerto;

void setup(){
  size(600,400);
  puerto = new Serial(this, "COM3", 115200);
}

void draw(){
  background(255,255,255);
  
  stroke(80,255,50);
  line(45, 300, width -20, 300);
  line(45, 30, 45, 300);
  
  int ancho = 50;
  int espacio = 50;
  int base = 300;
  int x = 70;

  for(int i=0; i<datos.size();i++){
    float altura = datos.get(i);
      if(altura > 100){
        stroke(255,0,0);
        fill(255,0,0);
      }else{
        stroke(0);
        fill(random(255),random(255),random(255));
      }
      rect(x, base - altura, ancho, altura);
      textSize(14);
      fill(200);
      text(altura, x + ancho/2, base - altura - 10);
  
      x += ancho + espacio;
   }
}

void serialEvent(Serial puerto){
 dato = puerto.readStringUntil('\n'); 
 if (dato != null){
     dato = trim(dato);
     println(dato);
     datos.add(float(dato));
     if (datos.size() >5){
       datos.remove(0);
     }
  }
}
