void GameStages(){
  imageMode(CORNER);
  
  bgSpeedX1 = 2;
  bgSpeedX2 = 16;
  bgSpeedX3 = width/12;
  bgSpeedX4 = width/16;
  image(Stage1BG2, bgX1, 0);
  image(Stage1BG2, bgX2, 0);
  image(Stage1BG3, bgX4, 0);
  
  if(bgX1 == -width){
    bgX1 = width;
  }
  bgX1 -= bgSpeedX1;
  if(bgX2 == -width){
    bgX2 = width;
  }
  bgX2 -= bgSpeedX1;
  
  if(bgX4 == -width){
    bgX4 = width*6;
  }
  bgX4 -= bgSpeedX4;
}
