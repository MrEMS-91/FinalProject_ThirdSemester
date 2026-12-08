void GameStages(){
  bgSpeedX1 = 2;
  bgSpeedX2 = 16;
  image(Stage1BG2, bgX1, 0);
  image(Stage1BG2, bgX2, 0);
  
  if(bgX1 == -width){
    bgX1 = width;
  }
  bgX1 -= bgSpeedX1;
  if(bgX2 == -width){
    bgX2 = width;
  }
  bgX2 -= bgSpeedX1;
}
