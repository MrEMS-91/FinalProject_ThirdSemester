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
  score = 25000;
  roundState = 0;
  bossTimer = 6000; //Debugging
  
  bossFightY1 = -(height/2);
  bossFightY2 = height/2;
  bossFightX1 = -width;
  
  levelTimer = 400;
}
