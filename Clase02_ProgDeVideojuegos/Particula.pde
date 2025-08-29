class Particula extends Posicion { // clase particula que hereda de la clase posicion
  private float vx, vy; // variable para la velocidad horizontal y vertical
  private float tamaño; // variable para el tamaño de las particulas
  private float transparencia; // variable para la transparencia de las particulas
  private color colorParticulas; // color de las particulas

  Particula(float x, float y) { // constructor de la clase particula
  // con parametros x e y 
    super(x, y); // Llama al constructor de la clase padre con los parámetros x e y.
    // super(x,y) inicializa los valores
    vx = random(-2, 2); // Asigna una velocidad horizontal aleatoria entre -2 y 2.
    vy = random(-2, 2); // Asigna una velocidad vertical aleatoria entre -2 y 2.
    tamaño = random(20, 30); // La partícula tendrá un tamaño aleatorio entre 20 y 30 píxeles.
    transparencia = 255; // Inicializa la transparencia al máximo valor (255 = completamente opaca).
    colorParticulas = color(random(255), random(255), random(255)); // color aleatorio para las partiulas
  }

  public void moverPart() {  // metodo para que la particula se mueva
  
    x += vx; // Actualiza la posición del objeto sumándole su velocidad en X 
    y += vy; // Actualiza la posición del objeto sumándole su velocidad en Y (vy).

    //  para que rebote horizontalmente
    if (x < 0 || x > width) { // la particula sale por la izquierda (x < 0) o la derecha (x > width),
      vx *= -1; //  se invierte la velocidad horizontal (vx *= -1).
    }

    // para que rebote verticalmente
    if (y < 0 || y > height) { // toca el borde superior (y < 0) o el inferior (y > height).
      vy *= -1;
    }

    transparencia -= 2.5; // desvanecimiento
    if (transparencia < 0) transparencia = 0;
  }

  public void dibujarPart() { // metodo para dibujar la particula
    fill(colorParticulas, transparencia); // color de la particula
    noStroke(); // sin bordes
    ellipse(x, y, tamaño, tamaño); // particula
  }
}
