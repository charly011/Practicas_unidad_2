import processing.serial.*;

Serial puerto;
String dato = ""; 
String t = "", h = "", tf = "";

int tope = 30;
ArrayList<Float> humedad = new ArrayList<Float>();
ArrayList<Float> temperatura = new ArrayList<Float>();
ArrayList<Float> tF2 = new ArrayList<Float>();

void setup(){
    size(800, 600);
    //print(Serial.list());
    puerto = new Serial(this, "COM4", 115200);
    puerto.bufferUntil('\n');
}

void draw(){
  background (255,255,255);
    //tabla de datos lado izquierdo
    for(int x=1; x<humedad.size() ;x++){
    fill(0);
      textSize(14);
      text ("Humedad: ",50, 15); 
      text (humedad.get(x),50,x*35); 
      text ("Temperatura C°: ",150,15);
      text(temperatura.get(x),150,x*35);
      text ("Temperatura °F: ",270,15); 
      text (tF2.get(x),270,x*35);
    
    }
    
    //Grafica de temperatura lado derecho
    stroke(0,255,0);
    line(410, 550, 780,550);
    line(410, 100, 420,552);
    if(temperatura.size() > 1){
        stroke(255,0,0);
        noFill();
        beginShape();
        for (int i = 0; i<temperatura.size();i++){
          float t = temperatura.get(i);
          float y = map(t, 0,50, 550,100);
          float x = map(i, 0, tope, 430,770);
          vertex(x,y);   
       }
       endShape();
    }
}

void SerialEvent(Serial puerto){
  
  dato = puerto.readStringUntil('\n');
  if (dato != null){
   dato = trim(dato);
   print(dato);
   String []val = dato.split("-");
   h = val[0];
   t = val[1];
   tf = val[2];
   humedad.add(float(h));
   temperatura.add(float(t));
   tF2.add(float(tf));
   
   if (humedad.size() > tope){
    humedad.remove(0); 
    temperatura.remove(0); 
    tF2.remove(0); 
   }
  }
}
