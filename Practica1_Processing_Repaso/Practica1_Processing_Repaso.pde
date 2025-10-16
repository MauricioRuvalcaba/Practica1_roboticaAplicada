import processing.serial.*;


Serial puerto;
String dato = "", t = "", h= "",tf = "";
int tope = 15;


ArrayList<Float> temperatura = new ArrayList<Float>();
ArrayList<Float> humedad = new ArrayList<Float>();
ArrayList<Float> tF2 = new ArrayList<Float>();



void setup(){

  size(800,600);
  
  //printArray(Serial.list()); #Linea para imprimir los puertos disponible
  puerto = new Serial(this,"COM6",115200);
  puerto.bufferUntil('\n');
  
 

}



void draw(){

    background(255,255,255);
    
    
    // Lado izquierdo muestra los datos en listas
    for( int x =1; x < humedad.size();x++){

      fill(0);
      textSize(14);
      text("Humedad: ",50,15);
      text(humedad.get(x),50,x*35);
      text("Temperatura C : ",150,15);
      text(temperatura.get(x),150,x*35);
      text("TemperaturaF: ",270,15);
      text(tF2.get(x),270,x*35);
 
}
  // Lado derecho muestra la grafica de los datos

       // Dibuja los ejes
stroke(0,255,0);
line(410,550,780,550);
line(410,100,410,552);

// Grafica temperatura (línea roja)
if (temperatura.size() > 1) {
    stroke(255,0,0); // Rojo
    noFill();
    beginShape();
    for (int i = 0; i < temperatura.size(); i++){
        float t = temperatura.get(i);
        float y = map(t,0,50,550,100);
        float x = map(i,0,tope,430,770);
        vertex(x,y);

        // Texto y valor de temperatura
        fill(0);
        textSize(14);
        text("temperaturaC: ", 430,225);
        text(t, 430,240);
    }
    endShape();


// Grafica humedad (línea azul)
if (humedad.size() > 1) {
    stroke(0,0,255); // Azul
    noFill();
    beginShape();
    for (int i = 0; i < humedad.size(); i++){
        float h = humedad.get(i);
        float y = map(h,0,100,550,100); // Suponiendo rango de humedad 0-100
        float x = map(i,0,tope,430,770);
        vertex(x,y);

        // Texto y valor de humedad
        fill(0);
        textSize(14);
        text("humedad: ", 430,290); // Cambia la posición para no empalmar con temperatura
        text(h, 430,301);
    }
    endShape();
}
// Grafica temperatura (línea verde)
if (tF2.size() > 1) {
    stroke(0,255,0); // verde
    noFill();
    beginShape();
    for (int i = 0; i < tF2.size(); i++){
        float t = tF2.get(i);
        float y = map(t,0,250,550,100);
        float x = map(i,0,tope,430,770);
        vertex(x,y);

        // Texto y valor de temperatura
        fill(0);
        textSize(14);
        text("temperaturaF: ", 430,370);
        text(t, 430,385);
    }
    endShape();
}
      
}
}

void serialEvent(Serial puerto){
  
  dato = puerto.readStringUntil('\n');
  
  
  if(dato != null){
      dato = trim(dato);
      println(dato);
      
      String []val = dato.split("-");
      
      h = val[0];
      t = val[1];
      tf = val[2];
      
      
      humedad.add(float(h));
      temperatura.add(float(t));
      tF2.add(float(tf));
      
      if(humedad.size() > tope){
      
        humedad.remove(0);
        temperatura.remove(0);
        tF2.remove(0);
      
     }
  }
}
