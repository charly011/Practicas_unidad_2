import processing.serial.*;
Serial puerto;
String dato="";
int tope = 15;
String t="",h="",tf="";
ArrayList<Float>temperatura = new ArrayList<Float>();
ArrayList<Float>humedad = new ArrayList<Float>();
ArrayList<Float>Tf = new ArrayList<Float>();


void setup(){
size(800,400);
puerto = new Serial(this,"COM3", 115200);
puerto.bufferUntil('\n');
}


void draw(){
background(255,255,255);
for(int x=1; x<tope; x++){
  fill(0);
  textSize(20);
  text("Humedad",50,15);
  text(humedad.get(x),50,x*35);
  text("Temperatura",150,15);
  text(temperatura.get(x),150,x*35);
  text("Temperatura °F",270,15);
  text(Tf.get(x),270,x*35);
 }
 
  stroke(0);
  line(410,550,780,550);
  line(410,100,410,552);
  
  if(temperatura.size()>1){
    stroke(255,0,0);
    noFill();
    beginShape();
    for(int i = 0; i< temperatura.size();i++){
      fill(0);
      textSize(20);
      text("Temperatura:",430,225);
      text(temperatura.get(i),430,240);
      
      float t = temperatura.get(i);
      float y = map(t,0,50,550,100);
      float x = map(i,0,tope,430,770);
      vertex(x,y);
    }
    endShape();
  }
}

void serialEvent(Serial puerto){
  dato = puerto.readStringUntil('\n');
  if (dato != null){
   dato = trim(dato);
   print(dato);
   String []val = dato.split("-");
   h=val[0];
   t=val[1];
   tf=val[2];
   
   humedad.add(float(h));
   temperatura.add(float(t));
   Tf.add(float(tf));
   
   if(humedad.size()>tope){
     humedad.remove(0);
     temperatura.remove(0);
     Tf.remove(0);
   }
  }
}
