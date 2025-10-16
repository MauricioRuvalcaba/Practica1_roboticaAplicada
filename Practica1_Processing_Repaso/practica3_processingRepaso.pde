import processing.serial.*;

String dato = "";
ArrayList<Float> datos = new ArrayList<Float>();
Serial puerto;
int modo = 0; // 0 = barras, 1 = puntos

void setup() {
  size(600, 400);
  puerto = new Serial(this, "COM3", 115200);
}

void draw() {
  background(255);

  // Líneas de referencia
  strokeWeight(1);
  stroke(255, 0, 0);
  line(50, 300, width - 20, 300);
  line(45, 30, 45, 300);

  int ancho = 50;    // ancho de barra
  int espacio = 55;  // espacio entre barras o puntos
  int base = 300;    // base para las barras
  int x = 70;        // posición inicial en X

  // Título de modo
  fill(0);
  textSize(18);
  textAlign(LEFT, TOP);
  if (modo == 0) {
    text("GRÁFICA DE BARRAS", 20, 10);
  } else {
    text("GRÁFICA DE PUNTOS", 20, 10);
  }

  for (int i = 0; i < datos.size(); i++) {
    float altura = datos.get(i);

    if (modo == 0) {
      // --- GRÁFICA DE BARRAS ---
      stroke(0);
      fill(80, 180, 255);
      rect(x, base - altura, ancho, altura); // Barra

      // Valor encima de la barra
      fill(0);
      textSize(16);
      textAlign(CENTER, BOTTOM);
      text(nf(altura, 1, 1), x + ancho / 2, base - altura - 5);
    } else {
      // --- GRÁFICA DE PUNTOS ---
      stroke(0);
      fill(255, 100, 80);
      float y = base - altura;
      ellipse(x + ancho / 2, y, 12, 12); // Punto

      // Valor encima del punto
      fill(0);
      textSize(16);
      textAlign(CENTER, BOTTOM);
      text(nf(altura, 1, 1), x + ancho / 2, y - 10);
    }

    x += espacio;
  }

  // Instrucción para el usuario
  fill(50);
  textSize(14);
  textAlign(RIGHT, BOTTOM);
  text("Presiona ESPACIO para cambiar de modo", width - 15, height - 10);
}

// Cambia entre barras y puntos al presionar espacio
void keyPressed() {
  if (key == ' ') {
    modo = 1 - modo; // Alterna entre 0 y 1
  }
}

void serialEvent(Serial puerto) {
  dato = puerto.readStringUntil('\n');
  if (dato != null) {
    dato = trim(dato); // Limpia espacios en blanco
    println(dato); // Imprime en consola para depurar
    float v = map(float(dato), 1, 1000, 1, 100);
    datos.add(v * 5); // Puedes ajustar el multiplicador para la escala
    if (datos.size() > 8) { // Máximo 8 datos en pantalla
      datos.remove(0);
    }
  }
}
