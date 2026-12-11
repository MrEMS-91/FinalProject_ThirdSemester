void PrepareRound()
{
  //The Moveset is Inactive
  playerX = width/4;
  playerY = height/2;
  playerLeft = false;
  playerRight = false;
  playerUp = false;
  playerDown = false;
  playerAction = false;
  timerTrans = 40;
  bgX1 = 0;
  roundStartX1 = 0;
  bgX2 = width;
  bgX4 = width*2;
  score = 0;
  roundState = 0;
  bossTimer = 6000; //Debugging
  invulnerable = 0;
  
  bossFightY1 = -(height/2);
  bossFightY2 = height/2;
  bossFightX1 = -width;
  
  levelTimer = 400;
  
  for (int i = 0; i < 3; i++) {

    enemigoX[i] = width + i * 150;
    enemigoY[i] = random(50, 550);
    enemigoActivo[i] = true;
  
    bombaX[i] = random(width/2, width-50);
    bombaY[i] = -100 - i * 150;
    bombaActiva[i] = true;
    balaActiva[i] = false;

    tiempoDisparo[i] = int(random(40, 150));
  }
  
  bossX = (width/4)*3;
  bossY = height/2;
}
