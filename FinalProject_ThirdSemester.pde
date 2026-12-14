import ddf.minim.*;

Minim minim;
//Menus SFX
AudioPlayer seMenuSelect, seInskiUnlock, seFoxyUnlock, seTouhouUnlock, seMenuConfirm, seMenuCancel, seCharConfirm, seCharLocked, seHardCoreOn, seHardCoreOff;

//General Music
AudioPlayer musMainMenu, musGameOver, musBossFight, musPinchModeBossFight, musEndOfDemo, musFoxyGameOver, musFoxyEndOfDemo;
//Level & Victory Music
AudioPlayer musMrCloudStage, musShinyaStage, musInskiStage, musMarisaStage, musSakuyaStage, musFoxyStage, musVictory, musFoxyVictory;
//UNUSED Music
AudioPlayer musCharSelect, musCodeMenu;

//Player Sounds
AudioPlayer seDeath, seInskiDeath, seFoxyDeath, seTouhouDeath;

//The Music Loops
int musMainMenuLoopStart = 2998, musMainMenuLoopEnd = 74998;
int musGameOverLoopStart = 81879, musGameOverLoopEnd = 104470;
int musBossFightLoopStart = 5055, musBossFightLoopEnd = 65914;
int musPinchModeBossFightLoopStart = 6151, musPinchModeBossFightLoopEnd = 61535;
int musEndOfDemoLoopStart = 10126, musEndOfDemoLoopEnd = 70748;
int musFoxyGameOverLoopStart = 0, musFoxyGameOverLoopEnd = 92750;
int musFoxyEndOfDemoLoopStart = 3790, musFoxyEndOfDemoLoopEnd = 80928;

int musMrCloudStageLoopStart = 614, musMrCloudStageLoopEnd = 80066;
int musShinyaStageLoopStart = 5550, musShinyaStageLoopEnd = 72141;
int musInskiStageLoopStart = 3311, musInskiStageLoopEnd = 162202;
int musMarisaStageLoopStart = 11371, musMarisaStageLoopEnd = 127826;
int musSakuyaStageLoopStart = 6668, musSakuyaStageLoopEnd = 236676;
int musFoxyStageLoopStart = 0, musFoxyStageLoopEnd = 131199;

int musCharSelectLoopStart = 0, musCharSelectLoopEnd = 23992;
int musCodeMenuLoopStart = 10665, musCodeMenuLoopEnd = 74663;

//Player Stuff
float playerX;
float playerY;
float playerSpeedX;
float playerSpeedY;
float playerCollX = 160;
float playerCollY = 120;
float playerCollCoordX = playerCollX/2;
float playerCollCoordY = playerCollY/2;
boolean playerLeft, playerRight, playerUp, playerDown, playerAction;
int invulnerable;
int healthPlayer;
float weaponID;
float[] disparoX = new float[20];
float[] disparoY = new float[20];
boolean[] disparoActivo = new boolean[20];

boolean soundTestPlay;
float soundTestID;

// Enemigo 1
float enemigoColl = 80;
float[] enemigoX = new float[3];
float[] enemigoY = new float[3];
boolean[] enemigoActivo = new boolean[3];
int[] esperaEnemigo = new int[3];
PImage imgenemy1; //---------------------------------------------------------------------------------------------------------------

// Enemigo 2
float bombaColl = 90;
float[] bombaX = new float[3];
float[] bombaY = new float[3];
boolean[] bombaActiva = new boolean[3];
int[] esperaBomba = new int[3];
PImage imgenemy2; //---------------------------------------------------------------------------------------------------------------

// BALAS ENEMIGAS
float[] balaX = new float[3];
float[] balaY = new float[3];
float[] balaVX = new float[3];
float[] balaVY = new float[3];
boolean[] balaActiva = new boolean[3];

int[] contador = new int[3];
int[] tiempoDisparo = new int[3];

//BOSSFIGHT
float bossX;
float bossY;
float Boss1CollX = 200;
float Boss1CollY = 150;

int pAX, pAY, pASX = 583, pASY = 700;
int dA = 0;
boolean showColl;
float bossTimer;
float levelTimer = 255;
PImage[] Boss = new Pimage[10];

//Game Variables
int gameState;
/**
Remember:
  0 - Disclaimer
  1 - Main Menu
  2 - Gameplay
  3 - GameOver
  4 - End of Demo
**/
int roundState;
/**
Remember:
  0 - Main Gameplay
  1 - Main BossFight
  2 - Secret BossFight
  3 - Victory Screen
**/
int charID;
/**
Remember:
  0 is Mr Cloud
  1 is Shinya
  2 is Inski (Secret)
  3 is Foxy (Secret, FNaF World)
  4 is Marisa (Secret, Touhou)
  5 is Sakuya (Secret, Touhou)
**/
int score;
int highScore;
boolean spawnHealthPoints, spawnWeaponUpgrades; 
int healthBoss;

//Secrets
boolean keyDPressed, keyTPressed, key1Pressed, key5Pressed, key7Pressed, key8Pressed, key9Pressed;
boolean isTouhouSecretActive, isInskiSecretActive, isFoxyFightersSecretActive;
boolean hardCore;

//Preloading the Assets
PImage charTextC, charTextS, charTextI, charTextF, charTextM, charTextU, charTextL;
PImage portraitC1, portraitC2, portraitS1, portraitS2, portraitI1, portraitI2, portraitI3, portraitF1, portraitF2, portraitF3, portraitM1, portraitM2, portraitM3, portraitU1, portraitU2, portraitU3, portraitB1, portraitB2, portraitT;
PImage hudWeaponR, hudWeaponB, hudWeaponG, hudWeaponY, hudWeaponP, hudWeaponI;
PImage MenuBG, MenuFG, CheckersBGblack, CheckersBGblue, SoundTestBorder, blackSquare;
PImage LowHealthEffect1, LowHealthEffect2, RoundStartTop, RoundStartText, RoundStartBottom, BossFightTop, BossFightText, BossFightBottom, SoundTestPlay, SoundTestPause, CRTEffect1, CRTEffect2;
PImage AlbumArtESCHATOS, AlbumArtMamorukun, AlbumArtNatsukiChronicles, AlbumArtUnknown, AlbumArtFNaFWorld, AlbumArtFuryRage, AlbumArtGINGAFORCE, AlbumArtTouhou6, AlbumArtTouhou8;

int pFrames = 2;
int sprFrame;

PImage[] planeC = new PImage[pFrames];
PImage[] planeS = new PImage[pFrames];
PImage[] planeI = new PImage[pFrames];
PImage[] planeF = new PImage[pFrames];
PImage[] planeM = new PImage[pFrames];
PImage[] planeU = new PImage[pFrames];

PImage Stage1BG1, Stage1BG2, Stage1BG3;
float bgX1;
float bgX2;
float bgX3;
float bgX4;
float a;
float bgSpeedX1, bgSpeedX2, bgSpeedX3, bgSpeedX4;
float roundStartX1, roundStartX2, roundStartX3, bossFightX1, bossFightY1, bossFightY2;
int timerTrans;
float effectSpeedX = 8;

void setup(){
  score = 0;
  a = 255;
  charID = 0;
  background(0);
  gameState = 0;
  roundState = 0;
  fullScreen();
  noStroke();
  PFont fontMain;
  fontMain = createFont("data/Fonts/PerfectDOSVGA437.ttf", 60);
  textFont(fontMain);
  
  //Loading Screen
  background(0, 0, 255);
  textAlign(CENTER);
  fill(255);
  textSize(150);
  text("[NO SIGNAL]", width/2, height/2);
  
  //The Secrets are Inactive
  hardCore = false;
  isTouhouSecretActive = false;
  isInskiSecretActive = false;
  isFoxyFightersSecretActive = false;
  
  PrepareRound();
  
  spawnHealthPoints = true;
  spawnWeaponUpgrades = true;
  
  highScore = 19870;
  dA = 0;
  showColl = false;
  
  //The Secret Inputs are Inactive
  keyDPressed = false;
  keyTPressed = false;
  key1Pressed = false;
  key5Pressed = false;
  key7Pressed = false;
  key8Pressed = false;
  key9Pressed = false;
  
  //SoundTest Stuff
  soundTestID = 0;
  soundTestPlay = false;
  
  //Audio
  minim = new Minim(this);
  
  PreloadSounds();
  PreloadAssets();
 //CARGA ENEMIGOS y BOSS --------------------------------------------------------------------------------------------------------------------------------
  imgenemy1 = loadImage("Images/Enemy1/Enemy1(1).png");
  imgenemy2 = loadImage("Images/Enemy2(1)/Enemy2 (1).png");
}

void draw(){

  if(gameState == 0) //Disclaimer
  {
    background(0);
    seMenuSelect.play();
    IntroGame();
  }
  else if(gameState == 1) //Main Menu + Character Select
  {
    StopAllSongs();
    background(MenuBG);
    
    musMainMenu.setGain(-7);
    musMainMenu.play();
    if(musMainMenu.position() >= musMainMenuLoopEnd){
      musMainMenu.cue(musMainMenuLoopStart);
    }
    
    MainMenu();
    
  }
  else if(gameState == 2) //Gameplay
  {
    background(Stage1BG1);
    GameStages();
    StopAllSongs();
    
    if (playerDown == true){
      playerY += playerSpeedY;
    }
    if (playerUp == true){
      playerY += (playerSpeedY)*-1;
    }
    if (playerRight == true){
      playerX += playerSpeedX;
    }
    if (playerLeft == true){
      playerX += (playerSpeedX)*-1;
    }
    if (playerUp == false || playerDown == false){
      playerY += (playerSpeedY)*0;
    }
    if (playerLeft == false || playerRight == false){
      playerX += (playerSpeedX)*0;
    }

    DrawPlayer();
    DrawBulletPlayer();
    
    
    if(roundState == 0)
    {
      DrawEnemies();
      
    
    if(bossTimer != 0)
    {
      bossTimer -= 1;
    }
    else if(bossTimer == 0)
    {
      PrepareTextTransition();
      if(hardCore == true)
      {
        roundState = 2;
      }
      else
      {
        roundState = 1;
      }
    }
      
      if(charID == 0)
      {
      musMrCloudStage.play();
      
        if(musMrCloudStage.position() >= musMrCloudStageLoopEnd)
        {
          musMrCloudStage.cue(musMrCloudStageLoopStart);
        }
      }
      else if(charID == 1)
      {
        musShinyaStage.play();
      
        if(musShinyaStage.position() >= musShinyaStageLoopEnd)
        {
          musShinyaStage.cue(musShinyaStageLoopStart);
        }
      }
      else if(charID == 2)
      {
        musInskiStage.play();
      
        if(musInskiStage.position() >= musInskiStageLoopEnd)
        {
          musInskiStage.cue(musInskiStageLoopStart);
        }
      }
      else if(charID == 3)
      {
        musFoxyStage.play();
        
        if(musFoxyStage.position() >= musFoxyStageLoopEnd)
        {
          musFoxyStage.cue(musFoxyStageLoopStart);
        }
      }
      else if(charID == 4)
      {
        musMarisaStage.play();
        
        if(musMarisaStage.position() >= musMarisaStageLoopEnd)
        {
          musMarisaStage.cue(musMarisaStageLoopStart);
        }
      }
      else if(charID == 5)
      {
        musSakuyaStage.play();
        
        if(musSakuyaStage.position() >= musSakuyaStageLoopEnd)
        {
          musSakuyaStage.cue(musSakuyaStageLoopStart);
        }
      }
    }
    else if(roundState == 1) //BossFight!
    {
      DrawEnemies();
      DrawBoss();
      
      musBossFight.play();
      if(musBossFight.position() >= musBossFightLoopEnd)
      {
        musBossFight.cue(musBossFightLoopStart);
      }
      
      if(healthBoss <= 0)
      {
        roundState = 3;
      }
    }
    else if(roundState == 2) //THE SECRET BOSSFIGHT!
    {
      DrawEnemies();
      DrawBoss();
      
      musPinchModeBossFight.play();
      if(musPinchModeBossFight.position() >= musPinchModeBossFightLoopEnd)
      {
        musPinchModeBossFight.cue(musPinchModeBossFightLoopStart);
      }
      
      if(healthBoss <= 0)
      {
        roundState = 3;
        playerAction = false;
      }
    }
    else if(roundState == 3) //YAY, YOU WON!!
    {
      if(charID == 3)
      {
        musFoxyVictory.play();
      }
      else
      {
        musVictory.play();
      }
      
      if(levelTimer != 0)
      {
        levelTimer -= 1;
      }
      else if(levelTimer == 0)
      {
        gameState = 4;
        a = 255;
      }
    }
    
    DrawScore();
  }
  else if(gameState == 3) //Game Over
  {
    StopAllSongs();
    
    for (int i = 0; i < 3; i++) {
      enemigoActivo[i] = false;
      bombaActiva[i] = false;
      balaActiva[i] = false;
    }
    for (int i = 0; i < 20; i++) {

    disparoActivo[i] = false;
    }
    
    background(0);
    GameOver();
    if(charID == 3)
    {
      seFoxyDeath.play();
      musFoxyGameOver.play();
      
      if(musFoxyGameOver.position() >= musFoxyGameOverLoopEnd)
      {
        musFoxyGameOver.cue(musFoxyGameOverLoopStart);
      }
    }
    else if(charID == 2)
    {
      seInskiDeath.play();
      musGameOver.play();
      
      if(musGameOver.position() >= musGameOverLoopEnd)
      {
        musGameOver.cue(musGameOverLoopStart);
      }
    }
    else if(charID == 4 || charID == 5)
    {
      seTouhouDeath.play();
      musGameOver.play();
      
      if(musGameOver.position() >= musGameOverLoopEnd)
      {
        musGameOver.cue(musGameOverLoopStart);
      }
    }
    else
    {
      seDeath.play();
      musGameOver.play();
      
      if(musGameOver.position() >= musGameOverLoopEnd)
      {
        musGameOver.cue(musGameOverLoopStart);
      }
    }
  }
  else if(gameState == 4) //End of Demo Screen
  {
    StopAllSongs();
    
    background(0);
    EndOfDemo();
    if(charID == 3)
    {
      musFoxyEndOfDemo.play();
      
      if(musFoxyEndOfDemo.position() >= musFoxyEndOfDemoLoopEnd)
      {
        musFoxyEndOfDemo.cue(musFoxyEndOfDemoLoopStart);
      }
    }
    else
    {
      musEndOfDemo.play();
      
      if(musEndOfDemo.position() >= musEndOfDemoLoopEnd)
      {
        musEndOfDemo.cue(musEndOfDemoLoopStart);
      }
    }
  }
  else if(gameState == 5) //SOUND TEST - DEV ONLY
  {
    seMenuConfirm.rewind();
    seMenuConfirm.pause();
    
    background(0);
    SoundTestMenu();
    if(soundTestPlay == true)
    {
      if(soundTestID == 0)
      {
        StopAllSongs();
        musMainMenu.play();
        if(musMainMenu.position() >= musMainMenuLoopEnd){
          musMainMenu.cue(musMainMenuLoopStart);
        }
      }
      else if(soundTestID == 1)
      {
        StopAllSongs();
        musCharSelect.play();
        if(musCharSelect.position() >= musCharSelectLoopEnd){
          musCharSelect.cue(musCharSelectLoopStart);
        }
      }
      else if(soundTestID == 2)
      {
        StopAllSongs();
        musCodeMenu.play();
        if(musCodeMenu.position() >= musCodeMenuLoopEnd){
          musCodeMenu.cue(musCodeMenuLoopStart);
        }
      }
      else if(soundTestID == 3)
      {
        StopAllSongs();
        musMrCloudStage.play();
        if(musMrCloudStage.position() >= musMrCloudStageLoopEnd)
        {
          musMrCloudStage.cue(musMrCloudStageLoopStart);
        }
      }
      else if(soundTestID == 4)
      {
        StopAllSongs();
        musShinyaStage.play();
        if(musShinyaStage.position() >= musShinyaStageLoopEnd)
        {
          musShinyaStage.cue(musShinyaStageLoopStart);
        }
      }
      else if(soundTestID == 5)
      {
        StopAllSongs();
        musInskiStage.play();
        if(musInskiStage.position() >= musInskiStageLoopEnd)
        {
          musInskiStage.cue(musInskiStageLoopStart);
        }
      }
      else if(soundTestID == 6)
      {
        StopAllSongs();
        musFoxyStage.play();
        if(musFoxyStage.position() >= musFoxyStageLoopEnd)
        {
          musFoxyStage.cue(musFoxyStageLoopStart);
        }
      }
      else if(soundTestID == 7)
      {
        StopAllSongs();
        musMarisaStage.play();
        if(musMarisaStage.position() >= musMarisaStageLoopEnd)
        {
          musMarisaStage.cue(musMarisaStageLoopStart);
        }
      }
      else if(soundTestID == 8)
      {
        StopAllSongs();
        musSakuyaStage.play();
        if(musSakuyaStage.position() >= musSakuyaStageLoopEnd)
        {
          musSakuyaStage.cue(musSakuyaStageLoopStart);
        }
      }
      else if(soundTestID == 9)
      {
        StopAllSongs();
        musBossFight.play();
        if(musBossFight.position() >= musBossFightLoopEnd)
        {
          musBossFight.cue(musBossFightLoopStart);
        }
      }
      else if(soundTestID == 10)
      {
        StopAllSongs();
        musPinchModeBossFight.play();
        if(musPinchModeBossFight.position() >= musPinchModeBossFightLoopEnd)
        {
          musPinchModeBossFight.cue(musPinchModeBossFightLoopStart);
        }
      }
      else if(soundTestID == 11)
      {
        StopAllSongs();
        musVictory.play();
      }
      else if(soundTestID == 12)
      {
        StopAllSongs();
        musFoxyVictory.play();
      }
      else if(soundTestID == 13)
      {
        StopAllSongs();
        musGameOver.play();
        if(musGameOver.position() >= musGameOverLoopEnd)
        {
          musGameOver.cue(musGameOverLoopStart);
        }
      }
      else if(soundTestID == 14)
      {
        StopAllSongs();
        musFoxyGameOver.play();
        if(musFoxyGameOver.position() >= musFoxyGameOverLoopEnd)
        {
          musFoxyGameOver.cue(musFoxyGameOverLoopStart);
        }
      }
      else if(soundTestID == 15)
      {
        StopAllSongs();
        musEndOfDemo.play();
        if(musEndOfDemo.position() >= musEndOfDemoLoopEnd)
        {
          musEndOfDemo.cue(musEndOfDemoLoopStart);
        }
      }
      else if(soundTestID == 16)
      {
        StopAllSongs();
        musFoxyEndOfDemo.play();
        if(musFoxyEndOfDemo.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musFoxyEndOfDemo.cue(musFoxyEndOfDemoLoopStart);
        }
      }
    }
    else
    {
      StopAllSongs();
    }
  }
}

void keyPressed(){
  //Confirm to Go To the Main Menu
  if(gameState == 0 && (key == 'o' || key == 'O'))
  {
    bgX1 = 0;
    bgX2 = -width;
    StopAllSongs();
    seMenuSelect.rewind();
    seMenuSelect.pause();
    seMenuConfirm.play();
    gameState = 1;
    PrepareRound();
    a = 255;
  }
  if(gameState == 1 && (key == 'K' || key == 'k')) //Start Journey
  {
    if(charID == 2 && isInskiSecretActive == false)
    {
      seCharLocked.rewind();
      seCharLocked.pause();
      seMenuSelect.rewind();
      seMenuSelect.pause();
      seCharLocked.play();
      a = 195;
    }
    else if(charID == 3 && isFoxyFightersSecretActive == false)
    {
      seCharLocked.rewind();
      seCharLocked.pause();
      seMenuSelect.rewind();
      seMenuSelect.pause();
      seCharLocked.play();
      a = 195;
    }
    else if((charID == 4 || charID == 5) && isTouhouSecretActive == false)
    {
      seCharLocked.rewind();
      seCharLocked.pause();
      seMenuSelect.rewind();
      seMenuSelect.pause();
      seCharLocked.play();
      a = 195;
    }
    else
    {
      PrepareRound();
      StopAllSongs();
      seCharLocked.rewind();
      seCharLocked.pause();
      seMenuSelect.rewind();
      seMenuSelect.pause();
      seCharConfirm.rewind();
      seCharConfirm.pause();
      seCharConfirm.play();
      CharStats();
      gameState = 2;
      a = 255;
    }
  }
  //Retry the Game (Game Over)
  if(gameState == 3 && (key == 'K' || key == 'k'))
  {
    PrepareRound();
    seMenuConfirm.rewind();
    seMenuConfirm.pause();
      
    StopAllSongs();
    
    seMenuConfirm.play();
    CharStats();
    gameState = 2;
    roundState = 0;
    a = 255;
  }
  //Back to the Main Menu (Game Over Screen)
  if(gameState == 3 && (key == 'O' || key == 'o'))
  {
    bgX1 = 0;
    bgX2 = -width;
    StopAllSongs();
    
    seMenuConfirm.rewind();
    seMenuConfirm.pause();
    seMenuCancel.rewind();
    seMenuCancel.pause();
    seMenuCancel.play();
    gameState = 1;
    charID = 0;
    roundState = 0;
    a = 255;
  }
  //Back to the Main Menu (End Of Demo Screen)
  if(gameState == 4 && (key == 'O' || key == 'o'))
  {
    bgX1 = 0;
    bgX2 = -width;
    StopAllSongs();
    
    seMenuCancel.rewind();
    seMenuCancel.pause();
    
    seMenuCancel.play();
    gameState = 1;
    charID = 0;
    roundState = 0;
    a = 255;
  }
  if(gameState == 1)
  {
    if(key == 'D' || key == 'd')
    {
      keyDPressed = true;
    }
    if(key == 'T' || key == 't')
    {
      keyTPressed = true;
    }
    if(key == '1')
    {
      key1Pressed = true;
    }
    if(key == '5')
    {
      key5Pressed = true;
    }
    if(key == '7')
    {
      key7Pressed = true;
    }
    if(key == '8')
    {
      key8Pressed = true;
    }
    if(key == '9')
    {
      key9Pressed = true;
    }
    
    if(key == 'a' || key == 'A'){
      seMenuSelect.rewind();
      seMenuSelect.play();
        
      //Previous Character
      if(charID == 0)
      {
        charID = 5;
      }
      else
      {
        charID -= 1;
      }
    }
    if(key == 'd' || key == 'D'){
      seMenuSelect.rewind();
      seMenuSelect.play();
      
      //Next Character
      if(charID == 5)
      {
        charID = 0;
      }
      else
      {
        charID += 1;
      }
    }
    
    if(key == 'h' || key == 'H')
    {
      if(hardCore == false)
      {
        seHardCoreOn.rewind();
        seHardCoreOn.play();
        hardCore = true;
        spawnHealthPoints = false;
        spawnWeaponUpgrades = false;
      }
      else
      {
        seHardCoreOff.rewind();
        seHardCoreOff.play();
        hardCore = false;
        spawnHealthPoints = true;
        spawnWeaponUpgrades = true;
      }
    }
  }
  else if(gameState == 2)
  {
    if(key == 'w' || key == 'W'){
      //Goin' Up
      playerUp = true;
    }
    if(key == 's' || key == 'S'){
      //Goin' Down
      playerDown = true;
    }
    if(key == 'a' || key == 'A'){
      //Goin' Left
      playerLeft = true;
    }
    if(key == 'd' || key == 'D'){
      //Goin' Right
      playerRight = true;
    }
    if(key == 'P' || key == 'p'){
      //Next Character
      if(showColl == false)
      {
        showColl = true;
        dA = 150;
      }
      else
      {
        showColl = false;
        dA = 0;
      }
    }
    
    if(roundState != 3)
    {
      if(key == 'r' || key == 'R')
      {
        healthPlayer = 0;
        //isGameOver = true;
        //Game Over Sounds
        seDeath.rewind();
        seDeath.pause();
        seInskiDeath.rewind();
        seInskiDeath.pause();
        seFoxyDeath.rewind();
        seFoxyDeath.pause();
        seTouhouDeath.rewind();
        seTouhouDeath.pause();
      }
      
      if(key == 'k' || key == 'K')
      {
      //Attacking
      playerAction = true;
      }
    }
  }
  //The Secrets Input
  if(gameState == 1 && isInskiSecretActive == false && (keyDPressed == true && key1Pressed == true && key5Pressed == true)) //D15 Code
  {
    seInskiUnlock.play();
    isInskiSecretActive = true;
  }
  if(gameState == 1 && isTouhouSecretActive == false && (keyTPressed == true && key9Pressed == true && key8Pressed == true)) //T98 Code
  {
    seTouhouUnlock.play();
    isTouhouSecretActive = true;
  }
  if(gameState == 1 && isFoxyFightersSecretActive == false && (key1Pressed == true && key9Pressed == true && key8Pressed == true && key7Pressed == true)) //1987 Code
  {
    seFoxyUnlock.play();
    isFoxyFightersSecretActive = true;
  }
  if(gameState == 1 && (keyDPressed == true && key9Pressed == true&& key1Pressed == true)) //D91 Code (Sound Test)
  {
    bgX1 = 0;
    bgX2 = -width;
    StopAllSongs();
    seMenuSelect.rewind();
    seMenuSelect.pause();
    seMenuConfirm.play();
    gameState = 5;
    soundTestPlay = false;
  }
  if(gameState == 5)
  {
    if(key == 'a' || key == 'A'){
      seMenuSelect.rewind();
      seMenuSelect.play();
      //Previous Song
      if(soundTestID == 0)
      {
        StopAllSongs();
        soundTestID = 16;
      }
      else
      {
        StopAllSongs();
        soundTestID -= 1;
      }
    }
    if(key == 'd' || key == 'D'){
      seMenuSelect.rewind();
      seMenuSelect.play();
      
      //Next Song
      if(soundTestID == 16)
      {
        soundTestID = 0;
      }
      else
      {
        soundTestID += 1;
      }
    }
    if(key == 'k' || key == 'K'){
      if(soundTestPlay == false)
      {
        StopAllSongs();
        soundTestPlay = true;
      }
      else
      {
        StopAllSongs();
        soundTestPlay = false;
      }
    }
  }
  if(gameState == 5 && (key == 'O' || key == 'o'))
  {
    exit();
  }
}

void keyReleased(){
  //Main Menu Secret Inputs
  if(gameState == 1)
  {
    if(key == 'D' || key == 'd')
    {
      keyDPressed = false;
    }
    if(key == 'T' || key == 't')
    {
      keyTPressed = false;
    }
    if(key == '1')
    {
      key1Pressed = false;
    }
    if(key == '5')
    {
      key5Pressed = false;
    }
    if(key == '7')
    {
      key7Pressed = false;
    }
    if(key == '8')
    {
      key8Pressed = false;
    }
    if(key == '9')
    {
      key9Pressed = false;
    }
  }
  else if(gameState == 2)
  {
    if(key == 'w' || key == 'W'){
      //Not Goin' Up
      playerUp = false;
    }
    if(key == 's' || key == 'S'){
      //Not Goin' Down
      playerDown = false;
    }
    if(key == 'a' || key == 'A'){
      //Not Goin' Left
      playerLeft = false;
    }
    if(key == 'd' || key == 'D'){
      //Not Goin' Right
      playerRight = false;
    }
    if(roundState != 3)
    {
      if(key == 'k' || key == 'K')
      {
        //Not Attacking
        playerAction = false;
      }
    }
  }
}
