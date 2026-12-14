void PreloadAssets(){
  //Main Menu Assets
  MenuBG = loadImage("data/Images/BG/Stage1_Sky.png");
  MenuFG = loadImage("data/Images/UI/Menus/Menu FG.png");
  CheckersBGblack = loadImage("data/Images/UI/Menus/Checker_Texture_Black.png");
  
  //Demo Stages
  Stage1BG1 = loadImage("data/Images/BG/Stage1_Sky_NoStars.png");
  Stage1BG2 = loadImage("data/Images/BG/Stage1_Sky_OnlyStars.png");
  Stage1BG3 = loadImage("data/Images/BG/Stage1_Cloud1.png");
  
  //Character Sprites
  for(int i = 0; i < pFrames; i++)
  {
    planeC[i] = loadImage("data/Images/Characters/Plane_MrCloud0" + (i+1) + ".png");
    planeS[i] = loadImage("data/Images/Characters/Plane_Shinya0" + (i+1) + ".png");
    planeI[i] = loadImage("data/Images/Characters/Plane_Shinya0" + (i+1) + ".png");
    planeF[i] = loadImage("data/Images/Characters/Plane_Shinya0" + (i+1) + ".png");
    planeM[i] = loadImage("data/Images/Characters/Plane_Shinya0" + (i+1) + ".png");
    planeU[i] = loadImage("data/Images/Characters/Plane_Shinya0" + (i+1) + ".png");
  }
  
  //Character Texts
  charTextC = loadImage("data/Images/UI/Menus/PlaceHolder_Text.png");
  charTextS = loadImage("data/Images/UI/Menus/Shinya_Text.png");
  charTextI = loadImage("data/Images/UI/Menus/PlaceHolder_Text.png");
  charTextF = loadImage("data/Images/UI/Menus/Foxy_Text.png");
  charTextM = loadImage("data/Images/UI/Menus/PlaceHolder_Text.png");
  charTextU = loadImage("data/Images/UI/Menus/PlaceHolder_Text.png");
  charTextL = loadImage("data/Images/UI/Menus/Locked_Text.png");
  
  //character Portraits
  portraitC1 = loadImage("data/Images/UI/HUD/Portrait_MrCloud_1.png");
  portraitC2 = loadImage("data/Images/UI/HUD/Portrait_MrCloud_2.png");
  portraitS1 = loadImage("data/Images/UI/HUD/Portrait_Shinya_1.png");
  portraitS2 = loadImage("data/Images/UI/HUD/Portrait_Shinya_2.png");
  portraitI1 = loadImage("data/Images/UI/HUD/Portrait_Inski_1.png");
  portraitI2 = loadImage("data/Images/UI/HUD/Portrait_Inski_2.png");
  portraitI3 = loadImage("data/Images/UI/HUD/Portrait_Inski_Locked.png");
  portraitF1 = loadImage("data/Images/UI/HUD/Portrait_Foxy_1.png");
  portraitF2 = loadImage("data/Images/UI/HUD/Portrait_Foxy_2.png");
  portraitF3 = loadImage("data/Images/UI/HUD/Portrait_Foxy_Locked.png");
  portraitM1 = loadImage("data/Images/UI/HUD/Portrait_Marisa_1.png");
  portraitM2 = loadImage("data/Images/UI/HUD/Portrait_Marisa_2.png");
  portraitM3 = loadImage("data/Images/UI/HUD/Portrait_Marisa_Locked.png");
  portraitU1 = loadImage("data/Images/UI/HUD/Portrait_Sakuya_1.png");
  portraitU2 = loadImage("data/Images/UI/HUD/Portrait_Sakuya_2.png");
  portraitU3 = loadImage("data/Images/UI/HUD/Portrait_Sakuya_Locked.png");
  
  portraitT = loadImage("data/Images/UI/HUD/Portrait_Template.png");
  
  portraitB1 = loadImage("data/Images/UI/HUD/Portrait_BossTemplateSize.png");
  portraitB2 = loadImage("data/Images/UI/HUD/Portrait_BossTemplateSize.png");
  
  //HUD Effects
  RoundStartTop = loadImage("data/Images/UI/TitleCards/RoundStartTop.png");
  RoundStartText = loadImage("data/Images/UI/TitleCards/RoundStartText.png");
  RoundStartBottom = loadImage("data/Images/UI/TitleCards/RoundStartBottom.png");
  BossFightTop = loadImage("data/Images/UI/TitleCards/BossFightBlackFXTop.png");
  BossFightText = loadImage("data/Images/UI/TitleCards/BossFightText.png");
  BossFightBottom = loadImage("data/Images/UI/TitleCards/BossFightBlackFXBottom.png");
  LowHealthEffect1 = loadImage("data/Images/UI/HUD/LowHealthEffect.png");
  LowHealthEffect2 = loadImage("data/Images/UI/HUD/LowHealthEffect_ALT.png");
  CRTEffect1 = loadImage("data/Images/UI/HUD/CRT TV Effect 1.png");
  CRTEffect2 = loadImage("data/Images/UI/HUD/CRT TV Effect 2.png");
  blackSquare = loadImage("data/Images/UI/HUD/Black Square.png");
  
  //Player & Boss HUD
  hudWeaponR = loadImage("data/Images/UI/HUD/Weapon_ActiveR.png");
  hudWeaponB = loadImage("data/Images/UI/HUD/Weapon_ActiveB.png");
  hudWeaponG = loadImage("data/Images/UI/HUD/Weapon_ActiveG.png");
  hudWeaponY = loadImage("data/Images/UI/HUD/Weapon_ActiveY.png");
  hudWeaponP = loadImage("data/Images/UI/HUD/Weapon_ActiveP.png");
  hudWeaponI = loadImage("data/Images/UI/HUD/Weapon_Inactive.png");
  
  //SoundTest Stuff
  CheckersBGblue = loadImage("data/Images/UI/Menus/Checker_Texture_Blue.png");
  SoundTestBorder = loadImage("data/Images/UI/Menus/SoundTestBorder.png");
  SoundTestPause = loadImage("data/Images/UI/Menus/SoundTestPause.png");
  SoundTestPlay = loadImage("data/Images/UI/Menus/SoundTestPlay.png");
  AlbumArtESCHATOS = loadImage("data/Images/AlbumArts/AlbumArtESCHATOS.png");
  AlbumArtMamorukun = loadImage("data/Images/AlbumArts/AlbumArtMamorukun.png");
  AlbumArtNatsukiChronicles = loadImage("data/Images/AlbumArts/AlbumArtNatsukiChronicles.png");
  AlbumArtUnknown = loadImage("data/Images/AlbumArts/AlbumArtNotFound.png");
  AlbumArtFNaFWorld = loadImage("data/Images/AlbumArts/AlbumArtFNaFWorld.png");
  AlbumArtFuryRage = loadImage("data/Images/AlbumArts/AlbumArtFuryRage.png");
  AlbumArtGINGAFORCE = loadImage("data/Images/AlbumArts/AlbumArtGINGAFORCE.png");
  AlbumArtTouhou6 = loadImage("data/Images/AlbumArts/AlbumArtTouhou6New.png");
  AlbumArtTouhou8 = loadImage("data/Images/AlbumArts/AlbumArtTouhou8.png");

  //ENEMIGOS y BOSS --------------------------------------------------------------------------------------------------------------------------------
  imgenemy1 = loadImage("Images/Enemy1/Enemy1(1).png");
  imgenemy2 = loadImage("Images/Enemy2(1)/Enemy2 (1).png");
  Boss[0] = loadImage("Images/Boss/Boss (1).png");
  Boss[1] = loadImage("Images/Boss/Boss (2).png");
  Boss[2] = loadImage("Images/Boss/Boss (3).png");
  Boss[3] = loadImage("Images/Boss/Boss (4).png");
  Boss[4] = loadImage("Images/Boss/Boss (5).png");
  Boss[5] = loadImage("Images/Boss/Boss (6).png");
  Boss[6] = loadImage("Images/Boss/Boss (7).png");
  Boss[7] = loadImage("Images/Boss/Boss (8).png");
  Boss[8] = loadImage("Images/Boss/Boss (9).png");
  Boss[9] = loadImage("Images/Boss/Boss (10).png");
}
