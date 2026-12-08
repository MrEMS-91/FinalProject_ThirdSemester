void DrawScore(){
  pAX = 7;
  pAY = height-380;
  
  if(roundState != 3)
  {
    tint(255);
    fill(255);
    textSize(30);
    textAlign(RIGHT);
    text("DEC15 DEMO BUILD - DO NOT DISTRIBUTE", width-33, height-15);
    
    if(charID == 0) //Mr Cloud
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(255);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {
        imageMode(CORNER);
        image(portraitC1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {
        imageMode(CORNER);
        image(portraitC2, pAX, pAY, pASX/2, pASY/2);
      }
    }
    else if(charID == 1) //Shinya
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(117, 77, 163);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {   
        imageMode(CORNER);
        image(portraitS1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {     
        imageMode(CORNER);
        image(portraitS2, pAX, pAY, pASX/2, pASY/2);
      }
    }
    else if(charID == 2) //Inski
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(50, 94, 255);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {  
        imageMode(CORNER);
        image(portraitI1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {     
        imageMode(CORNER);
        image(portraitI2, pAX, pAY, pASX/2, pASY/2);
      }
    }
    else if(charID == 3) //Foxy
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(178, 52, 52);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {     
        imageMode(CORNER);
        image(portraitF1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {     
        imageMode(CORNER);
        image(portraitF2, pAX, pAY, pASX/2, pASY/2);
      }
    }
    else if(charID == 4) //Marisa
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(242, 178, 72);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {     
        imageMode(CORNER);
        image(portraitM1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {     
        imageMode(CORNER);
        image(portraitM2, pAX, pAY, pASX/2, pASY/2);
      }
    }
    else if(charID == 5) //Sakuya
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("SCORE: " + score, 300, height-115);
      text("HP: " + healthPlayer, 300, height-55);
      fill(97, 99, 198);
      text("SCORE: " + score, 300, height-120);
      text("HP: " + healthPlayer, 300, height-60);
      
      if(healthPlayer >= 15)
      {     
        imageMode(CORNER);
        image(portraitU1, pAX, pAY, pASX/2, pASY/2);
      }
      else
      {     
        imageMode(CORNER);
        image(portraitU2, pAX, pAY, pASX/2, pASY/2);
      }
    }
  } 
  if(timerTrans != 0)
  {
    timerTrans -= 1;
  }
  else if(timerTrans == 0)
  {
    if(roundStartX1 >= width+15)
    {
      roundStartX1 += 0;
    }
    roundStartX1 += 45;
  }
  image(RoundStartText, roundStartX1, 0);
  
  fill(255, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
