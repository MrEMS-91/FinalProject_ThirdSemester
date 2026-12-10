void MainMenu(){
  imageMode(CORNER);
  bgSpeedX1 = 8;
  
  pAX = width-630;
  pAY = height-730;
  
  image(CheckersBGblack, bgX1, 0);
  image(CheckersBGblack, bgX2, 0);
  
  if(bgX1 == width){
    bgX1 = -width;
  }
  bgX1 += bgSpeedX1;
  if(bgX2 == width){
    bgX2 = -width;
  }
  bgX2 += bgSpeedX1;
  
  image(MenuFG, 0, 0);
  
  textAlign(CENTER);
  fill(255);
  textSize(120);
  text("EARTH FIGHTERS", (width/5)*2, (height/5)*1.5);
  if(charID == 0) //Mr Cloud
  {
    image(charTextC, pAX-670, pAY+320);
    image(portraitC1, pAX, pAY);
  }
  else if(charID == 1) //Shinya
  {
    image(charTextS, pAX-670, pAY+320);
    image(portraitS1, pAX, pAY);
  }
  else if(charID == 2) //Inski
  {
    if(isInskiSecretActive == true) //Its Active
    {
      image(charTextI, pAX-670, pAY+320);
      image(portraitI1, pAX, pAY);
    }
    else //Its Locked
    {
      image(charTextL, pAX-670, pAY+320);
      image(portraitI3, pAX, pAY);
    }
  }
  else if(charID == 3) //Foxy
  {
    if(isFoxyFightersSecretActive == true) //Its Active
    {
      image(charTextF, pAX-670, pAY+320);
      image(portraitF1, pAX, pAY);
    }
    else //Its Locked
    {
      image(charTextL, pAX-670, pAY+320);
      image(portraitF3, pAX, pAY);
    }
  }
  else if(charID == 4) //Marisa
  {
    if(isTouhouSecretActive == true) //Its Active
    {
      image(charTextM, pAX-670, pAY+320);
      image(portraitM1, pAX, pAY);
    }
    else //Its Locked
    {
      image(charTextL, pAX-670, pAY+320);
      image(portraitM3, pAX, pAY);
    }
  }
  else if(charID == 5) //Sakuya
  {
    if(isTouhouSecretActive == true) //Its Active
    {
      image(charTextU, pAX-670, pAY+320);
      image(portraitU1, pAX, pAY);
    }
    else //Its Locked
    {
      image(charTextL, pAX-670, pAY+320);
      image(portraitU3, pAX, pAY);
    }
  }
  if(hardCore == true)
  {
    textAlign(LEFT);
    fill(255, 0, 0);
    textSize(60);
    text("HARCORE ENABLED", 20, height - 20);
  }
  if(charID == 2 || charID == 3 || charID == 4 || charID == 5)
  {
    textAlign(CENTER);
    fill(255);
    textSize(60);
    text("This Character Is A Bonus Addon", (width/3)+40, (height/5)*3);
    text("And It's NOT LINKED to the Game's Lore", (width/3)+40, (height/5)*3.25);
  }
  
  fill(255);
  textSize(30);
  textAlign(RIGHT);
  text("DEC15 DEMO BUILD - DO NOT DISTRIBUTE", width-33, height-15);
  
  //Transition
  fill(0, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
