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
    
    
    //Only Debugging - The BossTimer
    text(String.format("%.0f", bossTimer), width-33, 30);
    
    
    if(roundState == 1 || roundState == 2)
    {
      fill(0);
      textSize(60);
      textAlign(LEFT);
      text("BOSS HP", (width/5)*3.75, 55);
      fill(255, 0, 0);
      text("BOSS HP", (width/5)*3.75, 60);
      
      
      noStroke();
      fill(255, 0, 0);
      if(hardCore == true)
      {
        rect((width/5)*2.35, 75, healthBoss*16, 50);
      }
      else
      {
        rect((width/5)*2.35, 75, healthBoss*16, 50);
      }
      
      strokeWeight(7);
      stroke(255);
      noFill();
      if(hardCore == true)
      {
        rect((width/5)*2.35, 75, 1200, 50);
      }
      else
      {
        rect((width/5)*2.35, 75, 800, 50);
      }
      noStroke();
      
      if(healthBoss >= 30)
      {
        imageMode(CORNER);
        image(portraitB1, width-(pAX+(pASX/3)), 5, pASX/3, pASY/3);
      }
      else
      {
        imageMode(CORNER);
        image(portraitB2, width-(pAX+(pASX/3)), 5, pASX/3, pASY/3);
      }
    }
    
    if(weaponID == 0)
    {
      imageMode(CORNER);
      image(hudWeaponG, (pAX+(pASX/2)), pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+90, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+180, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+270, pAY+110);
    }
    else if(weaponID == 1)
    {
      imageMode(CORNER);
      image(hudWeaponI, (pAX+(pASX/2)), pAY+110);
      image(hudWeaponY, (pAX+(pASX/2))+90, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+180, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+270, pAY+110);
    }
    else if(weaponID == 2)
    {
      imageMode(CORNER);
      image(hudWeaponI, (pAX+(pASX/2)), pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+90, pAY+110);
      image(hudWeaponB, (pAX+(pASX/2))+180, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+270, pAY+110);
    }
    else if(weaponID == 3)
    {
      imageMode(CORNER);
      image(hudWeaponI, (pAX+(pASX/2)), pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+90, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+180, pAY+110);
      image(hudWeaponP, (pAX+(pASX/2))+270, pAY+110);
    }
    else
    {
      imageMode(CORNER);
      image(hudWeaponI, (pAX+(pASX/2)), pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+90, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+180, pAY+110);
      image(hudWeaponI, (pAX+(pASX/2))+270, pAY+110);
    }
    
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
    
    imageMode(CORNER);
    image(BossFightTop, 0, bossFightY1);
    image(BossFightBottom, 0, bossFightY2);
    
    if(roundState == 0)
    {
      if(bossTimer <= 60)
      {
        bossFightY1 += 8;
        
        bossFightY2 -= 8;
      }
      if(bossTimer <= 5)
      {
        bossFightY1 = -(height/16);
        bossFightY2 = height/16;
        bossFightX1 += 30;
      }
      if(bossTimer == 2)
      {
        a = 255;
      }
    }
  }
  if(roundState == 3)
  {
    if(timerTrans != 0)
    {
      timerTrans -= 1;
    }
    else if(timerTrans == 0)
    {
      imageMode(CENTER);
      image(portraitT, width/3, (height/3)*1.45);
      
      if(score >= highScore)
      {
        textSize(120);
        fill(0);
        highScore = score;
        textAlign(CENTER);
        text("NEW HIGH SCORE!", width/2, (height/5)*1.05);
        textSize(120);
        fill(255, 247, 3);
        text("NEW HIGH SCORE!", width/2, (height/5)*1);
      }
    }
    fill(0);
    textSize(90);
    textAlign(LEFT);
    text("SCORE: " + score, width/2, (height/5)*2.55);
    fill(255);
    text("SCORE: " + score, width/2, (height/5)*2.5);
    
    fill(0);
    text("HIGH SCORE: " + highScore, width/2, (height/5)*3.15);
    fill(255, 247, 3);
    text("HIGH SCORE: " + highScore, width/2, (height/5)*3.1);
    
    if(timerTrans == 1)
    {
      a = 255;
    }
    
  }
  
  
  if(roundState == 0)
  {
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
  }
  if(roundState == 1 || roundState == 2)
  {
    if(timerTrans != 0)
    {
      timerTrans -= 1;
    }
    else if(timerTrans == 0)
    {
      bossFightY1 += -16;
        
      bossFightY2 -= -16;
       
      if(bossFightX1 >= width+15)
      {
        bossFightX1 += 0;
        bossFightY1 = -(height/2);
        bossFightY2 = height/2;
      }
      
    }
    bossFightX1 += 30;
    image(BossFightText, bossFightX1, 0);
  }
  
  fill(255, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
