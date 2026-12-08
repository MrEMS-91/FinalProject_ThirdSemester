void SoundTestMenu(){
  imageMode(CORNER);
  
  image(CheckersBGblue, bgX1, 0);
  image(CheckersBGblue, bgX2, 0);
  
  if(bgX1 == width){
    bgX1 = -width;
  }
  bgX1 += bgSpeedX1;
  if(bgX2 == width){
    bgX2 = -width;
  }
  bgX2 += bgSpeedX1;
  
  image(SoundTestBorder, 0, 0);
  
  textAlign(CENTER);
  textSize(120);
  fill(50);
  text("= SOUND TEST =", width/2, ((height/5)*1)+10);
  fill(180);
  text("= SOUND TEST =", width/2, ((height/5)*1)+5);
  fill(255);
  text("= SOUND TEST =", width/2, (height/5)*1);
  rect(width-345, height-345, 262, 262);
  
  if(soundTestID == 0) //Main Menu
  {
    fill(200);
    textSize(90);
    text("00 - Main Menu", width/2, (height/5)*2);
    textSize(60);
    text("Begginer's Luck [Training 1]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtNatsukiChronicles, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 1) //Character Select (UNUSED)
  {
    fill(200);
    textSize(90);
    text("01 - Character Select [UNUSED]", width/2, (height/5)*2);
    textSize(60);
    text("The Sign", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ESCHATOS", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtESCHATOS, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 2) //Codes Menu (UNUSED)
  {
    fill(200);
    textSize(90);
    text("02 - Codes Menu [UNUSED]", width/2, (height/5)*2);
    textSize(60);
    text("Timeline [Menu]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtNatsukiChronicles, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 3) //Mr Cloud Theme
  {
    fill(200);
    textSize(90);
    text("03 - Mr Cloud's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Dissatisfied Sand Yellow [Stage 3]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtNatsukiChronicles, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 4) //Shinya Theme
  {
    fill(200);
    textSize(90);
    text("04 - Shinya's Theme", width/2, (height/5)*2);
    textSize(60);
    text("SURVIVE", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ESCHATOS", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtESCHATOS, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 5) //Inski Theme
  {
    fill(200);
    textSize(90);
    text("05 - Inski's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Bust a Move! [Boss]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - GINGA FORCE", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtGINGAFORCE, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 6) //Foxy Theme
  {
    fill(200);
    textSize(90);
    text("06 - Foxy's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Fearless Fighter", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - FNaF World", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtFNaFWorld, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 7) //Marisa Theme
  {
    fill(200);
    textSize(90);
    text("07 - Marisa's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Love-Colored Master Spark", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Touhou 8: Imperishable Night", width/2, (height/5)*2.75);
    text("Composer - ZUN", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtTouhou8, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 8) //Sakuya Theme
  {
    fill(200);
    textSize(90);
    text("08 - Sakuya's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Lunar Clock - Luna Dial", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Touhou 6: the Embodiment of Scarlet Devil - New Classic", width/2, (height/5)*2.75);
    text("Composer - ZUN", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtTouhou6, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 9) //BossFight Theme
  {
    fill(200);
    textSize(90);
    text("09 - BossFight Theme (Main)", width/2, (height/5)*2);
    textSize(60);
    text("The Curse (Normal Boss)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtMamorukun, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 10) //BossFight Pinch Mode Theme
  {
    fill(200);
    textSize(90);
    text("10 - BossFight Theme (Pinch Mode)", width/2, (height/5)*2);
    textSize(60);
    text("The Curse Again (Revenge Boss)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtMamorukun, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 11) //Victory Theme
  {
    fill(200);
    textSize(90);
    text("11 - Victory Jingle (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Tea Break (Result)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtMamorukun, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 12) //Victory Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("12 - Victory Jingle (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Victory Jingle", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Security Breach: Fury's Rage", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtFuryRage, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 13) //Game Over Theme
  {
    fill(200);
    textSize(90);
    text("13 - Game Over (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Turning Point", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtNatsukiChronicles, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 14) //Game Over Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("14 - Game Over (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Ice Cave (UNUSED)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - FNaF World", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtFNaFWorld, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 15) //End of Demo Theme
  {
    fill(200);
    textSize(90);
    text("15 - End of Demo (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Memories [Training Lobby]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtNatsukiChronicles, width-350, height-350, 262, 262);
  }
  else if(soundTestID == 16) //End of Demo Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("16 - End of Demo (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Pyrrhic Victory (UNUSED)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ???", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
    imageMode(CORNER);
    image(AlbumArtUnknown, width-350, height-350, 262, 262);
  }
  
  if(soundTestPlay == true)
  {
    fill(0, 200, 0);
    textSize(90);
    text("I>", width/2, (height/5)*4);
    imageMode(CENTER);
    image(SoundTestPlay, width/2, (height/5)*4);
  }
  else
  {
    fill(200, 0, 0);
    textSize(90);
    text("||", width/2, (height/5)*4);
    imageMode(CENTER);
    image(SoundTestPause, width/2, (height/5)*4);
  }
}
