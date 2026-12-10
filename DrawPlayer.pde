void DrawPlayer(){
  sprFrame = (frameCount)/3 % pFrames;
  
  imageMode(CENTER);
  if(charID == 0){
    image(planeC[sprFrame], playerX, playerY);
  }
  else if(charID == 1){
    image(planeS[sprFrame], playerX, playerY);
  }
  else if(charID == 2){
    image(planeI[sprFrame], playerX, playerY);
  }
  else if(charID == 3){
    image(planeF[sprFrame], playerX, playerY);
  }
  else if(charID == 4){
    image(planeM[sprFrame], playerX, playerY);
  }
  else if(charID == 5){
    image(planeU[sprFrame], playerX, playerY);
  }
  
  fill(0,255,255, dA);
  rect(playerX - playerCollCoordX, playerY - playerCollCoordY, playerCollX, playerCollY);
  playerX = constrain(playerX, 40, width-playerCollCoordX);
  playerY = constrain(playerY, 40, height-playerCollCoordY); 
}
