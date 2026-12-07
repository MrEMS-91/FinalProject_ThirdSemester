void PreloadSounds()
{
  /**
  THIS SECTION IS FOR THE MELODIES FOR THE WHOLE PROJECT
  **/
  
  musMainMenu = minim.loadFile("data/BGM/musMainMenu.mp3"); //Main Menu
  musEndOfDemo = minim.loadFile("data/BGM/musEndOfDemo.mp3"); //End of Demo (General)
  //Game Over (General)
  musGameOver = minim.loadFile("data/BGM/musGameOver.mp3");
  //BossFights
  musBossFight = minim.loadFile("data/BGM/musBossTheme.mp3");
  musPinchModeBossFight = minim.loadFile("data/BGM/musSecretBossTheme.mp3");
  
  //Main Character Melodies
  musMrCloudStage = minim.loadFile("data/BGM/musMrCloudTheme.mp3");
  musShinyaStage = minim.loadFile("data/BGM/musShinyaTheme.mp3");
  musVictory = minim.loadFile("data/BGM/musVictoryJingle.mp3");
  
  //Secret Characters Melodies
  musInskiStage = minim.loadFile("data/BGM/musInskiTheme.mp3");
  musMarisaStage = minim.loadFile("data/BGM/musMarisaTheme.mp3");
  musSakuyaStage = minim.loadFile("data/BGM/musSakuyaTheme.mp3");
  
  musFoxyStage = minim.loadFile("data/BGM/musFoxyTheme.mp3");
  musFoxyVictory = minim.loadFile("data/BGM/musVictoryJingleFoxy.mp3");
  musFoxyGameOver = minim.loadFile("data/BGM/musGameOverFoxy.mp3"); //Game Over (Foxy)
  musFoxyEndOfDemo = minim.loadFile("data/BGM/musEndOfDemoFoxy.mp3"); //End of Demo (Foxy)
  
  //Unused Melodies, Exclusive of the SoundTest
  musCharSelect = minim.loadFile("data/BGM/musCharacterSelect.mp3");
  musCodeMenu = minim.loadFile("data/BGM/musCodeMenu.mp3");
  
  /**
  THIS SECTION IS FOR EVERY SINGLE SOUND EFFECT USED IN THE PROJECT
  **/
  
  //Menu Stuff
  seMenuSelect = minim.loadFile("data/SFX/seCharSelect.wav");
  seMenuConfirm = minim.loadFile("data/SFX/seMenuConfirm.wav");
  seMenuCancel = minim.loadFile("data/SFX/seMenuBack.wav");
  seCharConfirm = minim.loadFile("data/SFX/seCharConfirm.wav");
  seCharLocked = minim.loadFile("data/SFX/seCharLocked.wav");
  seHardCoreOn = minim.loadFile("data/SFX/seHardCoreOn.wav");
  seHardCoreOff = minim.loadFile("data/SFX/seHardCoreOff.wav");
  
  //Secrets Unlockments Jingles
  seInskiUnlock = minim.loadFile("data/SFX/seInskiUnlock.wav");
  seTouhouUnlock = minim.loadFile("data/SFX/seTouhouUnlock.wav");
  seFoxyUnlock = minim.loadFile("data/SFX/seFoxyUnlock.wav");
  
  //Player Sounds
  seDeath = minim.loadFile("data/SFX/seDefaultDeath.wav");
  seInskiDeath = minim.loadFile("data/SFX/seInskiDeath.wav");
  seFoxyDeath = minim.loadFile("data/SFX/seFoxyDeath.wav");
  seTouhouDeath = minim.loadFile("data/SFX/seTouhouDeath.wav");
  
  //Enemies Sounds
  
  //Bosses Sounds
  
  
  /**
  This Whole section is for the Assets from the Game, BECAUSE PROCESSING DIDNT WANTED TO LOAD THEM IN A SEPARATED FUNCTION
  **/
}
