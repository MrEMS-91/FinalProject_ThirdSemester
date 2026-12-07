void SoundTestMenu(){
  textAlign(CENTER);
  fill(255);
  textSize(120);
  text("= SOUND TEST =", width/2, (height/5)*1);
  
  if(soundTestID == 0) //Main Menu
  {
    fill(200);
    textSize(90);
    text("Main Menu", width/2, (height/5)*2);
    textSize(60);
    text("Begginer's Luck [Training 1]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 1) //Character Select (UNUSED)
  {
    fill(200);
    textSize(90);
    text("Character Select [UNUSED]", width/2, (height/5)*2);
    textSize(60);
    text("The Sign", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ESCHATOS", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 2) //Codes Menu (UNUSED)
  {
    fill(200);
    textSize(90);
    text("Codes Menu [UNUSED]", width/2, (height/5)*2);
    textSize(60);
    text("Timeline [Menu]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 3) //Mr Cloud Theme
  {
    fill(200);
    textSize(90);
    text("Mr Cloud's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Dissatisfied Sand Yellow [Stage 3]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 4) //Shinya Theme
  {
    fill(200);
    textSize(90);
    text("Shinya's Theme", width/2, (height/5)*2);
    textSize(60);
    text("SURVIVE", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ESCHATOS", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 5) //Inski Theme
  {
    fill(200);
    textSize(90);
    text("Inski's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Bust a Move! [Boss]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - GINGA FORCE", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 6) //Foxy Theme
  {
    fill(200);
    textSize(90);
    text("Foxy's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Fearless Fighter", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - FNaF World", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
  }
  else if(soundTestID == 7) //Marisa Theme
  {
    fill(200);
    textSize(90);
    text("Marisa's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Love-Colored Master Spark", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Touhou 8: Imperishable Night", width/2, (height/5)*2.75);
    text("Composer - ZUN", width/2, (height/5)*3);
  }
  else if(soundTestID == 8) //Sakuya Theme
  {
    fill(200);
    textSize(90);
    text("Sakuya's Theme", width/2, (height/5)*2);
    textSize(60);
    text("Lunar Clock - Luna Dial", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Touhou 6 :the Embodiment of Scarlet Devil - New Classic", width/2, (height/5)*2.75);
    text("Composer - ZUN", width/2, (height/5)*3);
  }
  else if(soundTestID == 9) //BossFight Theme
  {
    fill(200);
    textSize(90);
    text("BossFight Theme (Main)", width/2, (height/5)*2);
    textSize(60);
    text("The Curse (Normal Boss)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 10) //BossFight Pinch Mode Theme
  {
    fill(200);
    textSize(90);
    text("BossFight Theme (Pinch Mode)", width/2, (height/5)*2);
    textSize(60);
    text("The Curse Again (Revenge Boss)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 11) //Victory Theme
  {
    fill(200);
    textSize(90);
    text("Victory Jingle (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Tea Break (Result)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Mamorukun Curse!", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 12) //Victory Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("Victory Jingle (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Victory Jingle", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - Security Breach: Fury's Rage", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
  }
  else if(soundTestID == 13) //Game Over Theme
  {
    fill(200);
    textSize(90);
    text("Game Over (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Turning Point", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 14) //Game Over Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("Game Over (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Ice Cave (UNUSED)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - FNaF World", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
  }
  else if(soundTestID == 15) //End of Demo Theme
  {
    fill(200);
    textSize(90);
    text("End of Demo (Default)", width/2, (height/5)*2);
    textSize(60);
    text("Memories [Training Lobby]", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - NATSUKI CHRONICLES", width/2, (height/5)*2.75);
    text("Composer - Yousuke Yasui", width/2, (height/5)*3);
  }
  else if(soundTestID == 16) //End of Demo Theme (Foxy)
  {
    fill(200);
    textSize(90);
    text("End of Demo (Foxy)", width/2, (height/5)*2);
    textSize(60);
    text("Pyrrhic Victory (UNUSED)", width/2, (height/5)*2.5);
    textSize(40);
    text("Game - ???", width/2, (height/5)*2.75);
    text("Composer - Leon Riskin", width/2, (height/5)*3);
  }
  
  if(soundTestPlay == true)
  {
    fill(0, 200, 0);
    textSize(90);
    text("I>", width/2, (height/5)*4);
  }
  else
  {
    fill(200, 0, 0);
    textSize(90);
    text("||", width/2, (height/5)*4);
  }
}
