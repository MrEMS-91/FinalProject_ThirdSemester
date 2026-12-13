
void DrawEnemies(){

  // ENEMY 1
  for (int i = 0; i < 3; i++) {

    if (enemigoActivo[i]) {

      float dx = playerX + playerCollCoordX - enemigoX[i];
      float dy = playerY + playerCollCoordY - enemigoY[i];

      float distancia = sqrt(dx*dx + dy*dy);

      if (distancia > 0) {
        enemigoX[i] += dx/distancia * 2;
        enemigoY[i] += dy/distancia * 2;
      }

      // DIBUJAR IMAGEN ENEMY 1
      image(imgenemy1,
            enemigoX[i] - 50,
            enemigoY[i] - 50,
            200, 200);

    } else {

      esperaEnemigo[i]++;

      if (esperaEnemigo[i] > 90) {

        enemigoX[i] = width + random(50, 300);
        enemigoY[i] = random(70, 880);

        enemigoActivo[i] = true;
        esperaEnemigo[i] = 0;
      }
    }
  }


  // ENEMY 2
  for (int i = 0; i < 3; i++) {

    if (bombaActiva[i]) {

      bombaY[i] += 2;

      // DIBUJAR IMAGEN ENEMY 2
      image(imgenemy2,
            bombaX[i] - 50,
            bombaY[i] - 50,
            200, 200);

      contador[i]++;

      if (contador[i] > tiempoDisparo[i] &&
          !balaActiva[i]) {

        balaX[i] = bombaX[i];
        balaY[i] = bombaY[i];

        float dx = playerX + playerCollCoordX - balaX[i];
        float dy = playerY + playerCollCoordY - balaY[i];

        float distancia = sqrt(dx*dx + dy*dy);

        if (distancia > 0) {
          balaVX[i] = dx/distancia * 5;
          balaVY[i] = dy/distancia * 5;
        }

        balaActiva[i] = true;

        contador[i] = 0;
        tiempoDisparo[i] = int(random(40, 150));
      }

      if (bombaY[i] > height + 50) {

        bombaY[i] = -100;
        bombaX[i] = random(width/2, width-50);
        contador[i] = 0;
      }

    } else {

      esperaBomba[i]++;

      if (esperaBomba[i] > 90) {

        bombaX[i] = random(width/2, width-50);
        bombaY[i] = -100;

        bombaActiva[i] = true;
        esperaBomba[i] = 0;
      }
    }
  }


  // BALA ENEMIGO 2
  for (int i = 0; i < 3; i++) {

    if (balaActiva[i]) {

      balaX[i] += balaVX[i];
      balaY[i] += balaVY[i];

      fill(255, 150, 0);
      circle(balaX[i], balaY[i], 20);

      if (dist(balaX[i], balaY[i],
          playerX + playerCollCoordX,
          playerY + playerCollCoordY) < 21) {

        GotPlayerHit();
        balaActiva[i] = false;
      }

      if (balaX[i] < -30 || balaX[i] > width+30 ||
          balaY[i] < -30 || balaY[i] > height+30) {

        balaActiva[i] = false;
      }
    }
  }


  // COLISION ENEMY 1
  for (int i = 0; i < 3; i++) {

    if (enemigoActivo[i] &&
        dist(playerX + playerCollCoordX,
        playerY + playerCollCoordY,
        enemigoX[i], enemigoY[i]) < 45) {

      GotPlayerHit();
    }
  }


  // COLISION ENEMY 2
  for (int i = 0; i < 3; i++) {

    if (bombaActiva[i] &&
        dist(playerX + playerCollCoordX,
        playerY + playerCollCoordY,
        bombaX[i], bombaY[i]) < 53) {

      GotPlayerHit();
    }
  }


  if(healthPlayer <= 0)
  {
    StopAllSongs();
    gameState = 3;
    a = 255;
  }
}
