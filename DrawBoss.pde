void DrawBoss(){

void Boss(){

  // APARICION DEL JEFE
  if(!BossActivo && !BossDerrotado){

    if(millis() - tiempoInicioBoss >= 120000){

      if(BossX > width - 150){

        BossX -= velocidadX;

      }else{

        BossActivo = true;

      }

    }

  }

  // MOVIMIENTO NORMAL
  if(BossActivo && !BossDerrotado){

    BossY += velocidadY * direccionY;

    if(BossY >= height - 275){
      direccionY = -1;
    }

    if(BossY <= 275){
      direccionY = 1;
    }

  }

  // DERROTA DEL JEFE
  if(BossDerrotado){

    temblor = random(-5, 5);

    velocidadCaida += 0.15;

    BossY += velocidadCaida;

    BossX += temblor;

    // INICIAR CAIDA DE LOS LASERES
    for(int i = 0; i < NumLasers; i++){

      LaserCayendo[i] = true;

    }

  }

  // POSICION DE LOS LASERES ANTES DEL ATAQUE
  if(!LaserIniciado){

    for(int i = 0; i < NumLasers; i++){

      LaserX[i] = BossX;
      LaserY[i] = BossY;

    }

  }

  // ANIMACION DEL JEFE
  tiempoAnimacion++;

  if(tiempoAnimacion >= velocidadAnimacion){

    fotograma++;

    if(fotograma >= Boss.length){
      fotograma = 0;
    }

    tiempoAnimacion = 0;

  }

  // DIBUJAR JEFE
  image(Boss[fotograma], BossX, BossY, 550, 550);

  // BARRA DE VIDA
  if(BossActivo && !BossDerrotado){
    dibujarBarraVida();
  }

  // COMPROBAR DERROTA
  if(vidaBoss <= 0 && !BossDerrotado){

    BossDerrotado = true;
    BossActivo = false;

  }

}
   
