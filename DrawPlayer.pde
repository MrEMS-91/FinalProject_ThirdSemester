void DrawPlayer(){
  sprFrame = (frameCount)/3 % pFrames;
  
  // Proteccion temporal
  if (invulnerable > 0) {
    invulnerable--;
  }
  
  if(playerAction == true)
  {
    for (int i = 0; i < 20; i++) {
  
      if (!disparoActivo[i]) {
  
        disparoX[i] = playerX + 40;
        disparoY[i] = playerY + 20;
  
        disparoActivo[i] = true;
        break;
      }
    }
  }
  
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
