void DrawBulletPlayer(){
  for (int i = 0; i < 20; i++) {

    if (disparoActivo[i]) {

      disparoX[i] += 8;

      fill(255, 255, 0);
      circle(disparoX[i], disparoY[i], 15);

      // colision disparo juagor
      for (int j = 0; j < 3; j++) {

        if (enemigoActivo[j] && dist(disparoX[i], disparoY[i],enemigoX[j], enemigoY[j]) < 30) {
          
          score += 10;
          enemigoActivo[j] = false;
          esperaEnemigo[j] = 0;
          disparoActivo[i] = false;
          
        }
      }

      // GOLPEAR BOMBARDEROS
      for (int j = 0; j < 3; j++) {

        if (bombaActiva[j] && dist(disparoX[i], disparoY[i], bombaX[j], bombaY[j]) < 40) {
          score += 30;
          
          bombaActiva[j] = false;
          esperaBomba[j] = 0;
          disparoActivo[i] = false;
        }
      }

      if (disparoX[i] > width) {
        disparoActivo[i] = false;
      }
      
      // GOLPEAR JEFE
      if(roundState == 1 || roundState == 2)
      {
        if (dist(disparoX[i], disparoY[i], bossX, bossY) < 40) {
          healthBoss -= 5;
          disparoActivo[i] = false;
        }
      }

      if (disparoX[i] > width) {
        disparoActivo[i] = false;
      }
    }
  }
}
