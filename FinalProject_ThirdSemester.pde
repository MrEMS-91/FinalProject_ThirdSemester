import ddf.minim.*;

Minim minim;
//Menus SFX
AudioPlayer seMenuSelect, seInskiUnlock, seFoxyUnlock, seTouhouUnlock, seMenuConfirm, seMenuCancel;
//General Music
AudioPlayer musMainMenu, musGameOver, musBossFight, musPinchModeBossFight, musEndOfDemo, musFoxyGameOver, musFoxyEndOfDemo;
//Level & Victory Music
AudioPlayer musMrCloudStage, musShinyaStage, musInskiStage, musMarisaStage, musSakuyaStage, musFoxyStage, musVictory, musFoxyVictory;
//The Music Loops
int musMainMenuLoopStart = 2998, musMainMenuLoopEnd = 74998;
int musEndOfDemoLoopStart = 10126, musEndOfDemoLoopEnd = 70748;
int musFoxyEndOfDemoLoopStart = 10126, musFoxyEndOfDemoLoopEnd = 70748;

//Player Stuff
float playerX;
float playerY;
float playerSpeedX;
float playerSpeedY;
boolean playerLeft, playerRight, playerUp, playerDown, playerAction;
float weaponID;
int healthPlayer;

//Game Variables
int gameState;
int roundState;
/**
Remember:
  0 - Main Gameplay
  1 - Main BossFight
  2 - Secret BossFight
  3 - Victory Screen
**/
int menuOption;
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
int healthBoss;

//Secrets
boolean keyDPressed, keyTPressed, key1Pressed, key5Pressed, key7Pressed, key8Pressed, key9Pressed;
boolean isTouhouSecretActive, isInskiSecretActive, isFoxyFightersSecretActive;
boolean isPlayerIdleForTooLong, isAnomalyActive;

void setup(){
  charID = 3;
  background(0);
  gameState = 3;
  roundState = 3;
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
  isTouhouSecretActive = false;
  isInskiSecretActive = false;
  isFoxyFightersSecretActive = false;
  
  //The Moveset is Inactive
  playerX = width/4;
  playerY = height/2;
  playerSpeedX = 10;
  playerSpeedY = 10;
  playerLeft = false;
  playerRight = false;
  playerUp = false;
  playerDown = false;
  playerAction = false;
  
  //The Secret Inputs are Inactive
  keyDPressed = false;
  keyTPressed = false;
  key1Pressed = false;
  key5Pressed = false;
  key7Pressed = false;
  key8Pressed = false;
  key9Pressed = false;
  
  //Audio
  minim = new Minim(this);
  
  //Menu Stuff
  seMenuSelect = minim.loadFile("data/SFX/seCharSelect.wav");
  seMenuConfirm = minim.loadFile("data/SFX/seMenuConfirm.wav");
  seMenuCancel = minim.loadFile("data/SFX/seMenuBack.wav");
  
  //General Music
  musMainMenu = minim.loadFile("data/BGM/musMainMenu.mp3");
  musEndOfDemo = minim.loadFile("data/BGM/musEndOfDemo.mp3");
  musGameOver = minim.loadFile("data/BGM/musGameOver.mp3");
  musBossFight = minim.loadFile("data/BGM/musBossTheme.mp3");
  musPinchModeBossFight = minim.loadFile("data/BGM/musSecretBossTheme.mp3");
  musVictory = minim.loadFile("data/BGM/musVictoryJingle.mp3");
  musMrCloudStage = minim.loadFile("data/BGM/musMrCloudTheme.mp3");
  musShinyaStage = minim.loadFile("data/BGM/musShinyaTheme.mp3");
  
  //Music Secrets (and Unlockment Jingles)
  seInskiUnlock = minim.loadFile("data/SFX/seInskiUnlock.wav");
  musInskiStage = minim.loadFile("data/BGM/musInskiTheme.mp3");
  
  seTouhouUnlock = minim.loadFile("data/SFX/seTouhouUnlock.wav");
  musMarisaStage = minim.loadFile("data/BGM/musMarisaTheme.mp3");
  musSakuyaStage = minim.loadFile("data/BGM/musSakuyaTheme.mp3");
  
  seFoxyUnlock = minim.loadFile("data/SFX/seFoxyUnlock.wav");
  musFoxyStage = minim.loadFile("data/BGM/musFoxyTheme.mp3");
  musFoxyVictory = minim.loadFile("data/BGM/musVictoryJingleFoxy.mp3");
  musFoxyGameOver = minim.loadFile("data/BGM/musGameOverFoxy.mp3");
  musFoxyEndOfDemo = minim.loadFile("data/BGM/musEndOfDemoFoxy.mp3");
}

void draw(){
  background(20);

  if(gameState == 0) //Disclaimer
  {
    background(0);
    seMenuSelect.play();
    IntroGame();
  }
  else if(gameState == 1) //Main Menu + Character Select
  {
    background(25, 0, 25);
    MainMenu();
    musMainMenu.setGain(-7);
    musMainMenu.play();
    if(musMainMenu.position() >= musMainMenuLoopEnd){
      musMainMenu.cue(musMainMenuLoopStart);
    }
  }
  else if(gameState == 2) //Gameplay
  {
    musMainMenu.rewind();
    musMainMenu.pause();
    background(4, 3, 57);
    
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
    
    DrawScore();
    DrawPlayer();
    
    
    if(roundState == 0)
    {
      DrawEnemies();
      
      if(charID == 0)
      {
      musMrCloudStage.play();
      
        if(musMrCloudStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musMrCloudStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else if(charID == 1)
      {
        musShinyaStage.play();
      
        if(musShinyaStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musShinyaStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else if(charID == 2)
      {
        musInskiStage.play();
      
        if(musInskiStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musInskiStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else if(charID == 3)
      {
        musFoxyStage.play();
        
        if(musFoxyStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musFoxyStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else if(charID == 4)
      {
        musMarisaStage.play();
        
        if(musMarisaStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musMarisaStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else if(charID == 5)
      {
        musSakuyaStage.play();
        
        if(musSakuyaStage.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musSakuyaStage.cue(musFoxyEndOfDemoLoopStart);
        }
      }
    }
    else if(roundState == 1) //BossFight!
    {
      DrawEnemies();
      DrawBoss();
      
      musMrCloudStage.rewind();
      musMrCloudStage.pause();
      musShinyaStage.rewind();
      musShinyaStage.pause();
      musInskiStage.rewind();
      musInskiStage.pause();
      musFoxyStage.rewind();
      musFoxyStage.pause();
      musMarisaStage.rewind();
      musMarisaStage.pause();
      musSakuyaStage.rewind();
      musSakuyaStage.pause();
      musBossFight.play();
        
      if(musBossFight.position() >= musFoxyEndOfDemoLoopEnd)
      {
        musBossFight.cue(musFoxyEndOfDemoLoopStart);
      }
    }
    else if(roundState == 2) //THE SECRET BOSSFIGHT!
    {
      DrawEnemies();
      DrawBoss();
      
      musMrCloudStage.rewind();
      musMrCloudStage.pause();
      musShinyaStage.rewind();
      musShinyaStage.pause();
      musInskiStage.rewind();
      musInskiStage.pause();
      musFoxyStage.rewind();
      musFoxyStage.pause();
      musMarisaStage.rewind();
      musMarisaStage.pause();
      musSakuyaStage.rewind();
      musSakuyaStage.pause();
      musPinchModeBossFight.play();
        
      if(musPinchModeBossFight.position() >= musFoxyEndOfDemoLoopEnd)
      {
        musPinchModeBossFight.cue(musFoxyEndOfDemoLoopStart);
      }
    }
    else if(roundState == 3) //YAY, YOU WON!!
    {
      musMrCloudStage.rewind();
      musMrCloudStage.pause();
      musShinyaStage.rewind();
      musShinyaStage.pause();
      musInskiStage.rewind();
      musInskiStage.pause();
      musFoxyStage.rewind();
      musFoxyStage.pause();
      musMarisaStage.rewind();
      musMarisaStage.pause();
      musSakuyaStage.rewind();
      musSakuyaStage.pause();
      musBossFight.rewind();
      musBossFight.pause();
      musPinchModeBossFight.rewind();
      musPinchModeBossFight.pause();
      if(charID == 3)
      {
        musFoxyVictory.play();
      }
      else
      {
        musVictory.play();
      }
    }
  }
  else if(gameState == 3) //Game Over
  {
    musMrCloudStage.rewind();
    musMrCloudStage.pause();
    musShinyaStage.rewind();
    musShinyaStage.pause();
    musInskiStage.rewind();
    musInskiStage.pause();
    musFoxyStage.rewind();
    musFoxyStage.pause();
    musMarisaStage.rewind();
    musMarisaStage.pause();
    musSakuyaStage.rewind();
    musSakuyaStage.pause();
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    seMenuConfirm.rewind();
    seMenuConfirm.pause();
    
    background(0);
    GameOver();
    if(charID == 3)
      {
        musFoxyGameOver.play();
        
        if(musFoxyGameOver.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musFoxyGameOver.cue(musFoxyEndOfDemoLoopStart);
        }
      }
      else
      {
        musGameOver.play();
        
        if(musGameOver.position() >= musFoxyEndOfDemoLoopEnd)
        {
          musGameOver.cue(musFoxyEndOfDemoLoopStart);
        }
      }
  }
  else if(gameState == 4) //End of Demo Screen
  {
    musMrCloudStage.rewind();
    musMrCloudStage.pause();
    musShinyaStage.rewind();
    musShinyaStage.pause();
    musInskiStage.rewind();
    musInskiStage.pause();
    musFoxyStage.rewind();
    musFoxyStage.pause();
    musMarisaStage.rewind();
    musMarisaStage.pause();
    musSakuyaStage.rewind();
    musSakuyaStage.pause();
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    seMenuConfirm.rewind();
    seMenuConfirm.pause();
    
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
}

void keyPressed(){
  //Confirm to Begin the Journey
  if(gameState == 0 && (key == 'K' || key == 'k'))
  {
    seMenuSelect.rewind();
    seMenuSelect.pause();
    seMenuConfirm.play();
    gameState = 1;
    roundState = 0;
  }
  //Retry the Game (Game Over)
  if(gameState == 3 && (key == 'K' || key == 'k'))
  {
    musGameOver.rewind();
    musFoxyGameOver.rewind();
    musGameOver.pause();
    musFoxyGameOver.pause();
    
    seMenuConfirm.play();
    gameState = 2;
    roundState = 0;
  }
  //Back to the Main Menu (Game Over Screen)
  if(gameState == 3 && (key == 'O' || key == 'o'))
  {
    musGameOver.rewind();
    musFoxyGameOver.rewind();
    musGameOver.pause();
    musFoxyGameOver.pause();
    
    seMenuCancel.play();
    gameState = 1;
    charID = 0;
    roundState = 0;
  }
  //Back to the Main Menu (End Of Demo Screen)
  if(gameState == 4 && (key == 'O' || key == 'o'))
  {
    musEndOfDemo.rewind();
    musFoxyEndOfDemo.rewind();
    musEndOfDemo.pause();
    musFoxyEndOfDemo.pause();
    
    seMenuCancel.play();
    gameState = 1;
    charID = 0;
    roundState = 0;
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
    if(key == 'z' || key == 'Z'){
      //Shooting
      playerAction = true;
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
    if(key == 'z' || key == 'Z'){
      //Not Shooting
      playerAction = false;
    }
  }
}
