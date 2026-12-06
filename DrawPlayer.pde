void DrawPlayer(){
  fill(0,255,255);
  circle(playerX, playerY, 80);
  playerX = constrain(playerX, 40, width-40);
  playerY = constrain(playerY, 40, width-40); 
}
