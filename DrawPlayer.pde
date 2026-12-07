void DrawPlayer(){
  fill(0,255,255);
  rect(playerX - playerCollCoordX, playerY - playerCollCoordY, playerCollX, playerCollY);
  circle(playerX, playerY, 80);
  playerX = constrain(playerX, 40, width-40);
  playerY = constrain(playerY, 40, width-40); 
}
