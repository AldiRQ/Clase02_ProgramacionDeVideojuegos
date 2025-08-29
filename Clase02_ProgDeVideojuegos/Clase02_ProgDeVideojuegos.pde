
ArrayList<Particula> particulas; // declara una lista de particulas

void setup() {
  size(500, 500); // tamaño del lienzo
  particulas = new ArrayList<Particula>(); // inicializa la lista de particulas, permite crear paticulas mientras el programa corre
 
}

void draw() {
  background(#0F0F0F); // color de fondo del lienzo

// Actualizar y mostrar partículas
  for (int i = particulas.size() - 1; i >= 0; i--) { // bucle que Recorre el ArrayList de partículas de atrás hacia adelante
  
    Particula part = particulas.get(i); // Obtiene la partícula en la posición i
    
    part.moverPart(); // Llama al método que actualiza la posición de la partícula
    part.dibujarPart(); // Llama al método que Dibuja la partícula en el lienzo

    if (part.transparencia <= 0) { // si la transparencia de la particula es igual o menor a 0 se hace invisible
      particulas.remove(i); // eliminar si ya es invisible
    }
  }
}

void mousePressed() { // meetodo para usar el mouse

//para que se cree el efecto de explosion
  for (int i = 0; i < 10; i++) { // Repite el bloque 10 veces
    particulas.add(new Particula(mouseX, mouseY)); // particulas.add(...)  La guarda en una lista para animarla
    // new Particula(mouseX, mouseY)  Crea una partícula en la posición del mouse
  }
  
}
