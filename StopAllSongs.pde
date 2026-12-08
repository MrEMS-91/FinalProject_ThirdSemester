void StopAllSongs(){
  
  if(gameState == 0)
  {
    //General Themes
    musMainMenu.rewind();
    musMainMenu.pause();
    musGameOver.rewind();
    musGameOver.pause();
    musFoxyGameOver.rewind();
    musFoxyGameOver.pause();
    
    //Unused Themes
    musCharSelect.rewind();
    musCharSelect.pause();
    musCodeMenu.rewind();
    musCodeMenu.pause();
    
    //Level Themes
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
    
    //BossFight Themes
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    
    //Victory Jingles
    musVictory.rewind();
    musVictory.pause();
    musFoxyVictory.rewind();
    musFoxyVictory.pause();
    
    //End of Demo Themes
    musEndOfDemo.rewind();
    musEndOfDemo.pause();
    musFoxyEndOfDemo.rewind();
    musFoxyEndOfDemo.pause();
    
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
  else if(gameState == 1)
  {
    //General Themes
    musGameOver.rewind();
    musGameOver.pause();
    musFoxyGameOver.rewind();
    musFoxyGameOver.pause();
    
    //Unused Themes
    musCharSelect.rewind();
    musCharSelect.pause();
    musCodeMenu.rewind();
    musCodeMenu.pause();
    
    //Level Themes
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
    
    //BossFight Themes
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    
    //Victory Jingles
    musVictory.rewind();
    musVictory.pause();
    musFoxyVictory.rewind();
    musFoxyVictory.pause();
    
    //End of Demo Themes
    musEndOfDemo.rewind();
    musEndOfDemo.pause();
    musFoxyEndOfDemo.rewind();
    musFoxyEndOfDemo.pause();
  }
  else if(gameState == 2)
  {
    if(roundState == 0)
    {
      //General Themes
      musMainMenu.rewind();
      musMainMenu.pause();
      musGameOver.rewind();
      musGameOver.pause();
      musFoxyGameOver.rewind();
      musFoxyGameOver.pause();
      
      //Unused Themes
      musCharSelect.rewind();
      musCharSelect.pause();
      musCodeMenu.rewind();
      musCodeMenu.pause();
      
      //BossFight Themes
      musBossFight.rewind();
      musBossFight.pause();
      musPinchModeBossFight.rewind();
      musPinchModeBossFight.pause();
      
      //Victory Jingles
      musVictory.rewind();
      musVictory.pause();
      musFoxyVictory.rewind();
      musFoxyVictory.pause();
      
      //End of Demo Themes
      musEndOfDemo.rewind();
      musEndOfDemo.pause();
      musFoxyEndOfDemo.rewind();
      musFoxyEndOfDemo.pause();
      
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
    else if(roundState == 1 || roundState == 2)
    {
      //General Themes
      musMainMenu.rewind();
      musMainMenu.pause();
      musGameOver.rewind();
      musGameOver.pause();
      musFoxyGameOver.rewind();
      musFoxyGameOver.pause();
      
      //Level Themes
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
      
      //Unused Themes
      musCharSelect.rewind();
      musCharSelect.pause();
      musCodeMenu.rewind();
      musCodeMenu.pause();
      
      //Victory Jingles
      musVictory.rewind();
      musVictory.pause();
      musFoxyVictory.rewind();
      musFoxyVictory.pause();
      
      //End of Demo Themes
      musEndOfDemo.rewind();
      musEndOfDemo.pause();
      musFoxyEndOfDemo.rewind();
      musFoxyEndOfDemo.pause();
      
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
    else if(roundState == 3)
    {
      //General Themes
      musMainMenu.rewind();
      musMainMenu.pause();
      musGameOver.rewind();
      musGameOver.pause();
      musFoxyGameOver.rewind();
      musFoxyGameOver.pause();
      
      //Level Themes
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
      
      //Unused Themes
      musCharSelect.rewind();
      musCharSelect.pause();
      musCodeMenu.rewind();
      musCodeMenu.pause();
      
      //BossFight Themes
      musBossFight.rewind();
      musBossFight.pause();
      musPinchModeBossFight.rewind();
      musPinchModeBossFight.pause();
      
      //End of Demo Themes
      musEndOfDemo.rewind();
      musEndOfDemo.pause();
      musFoxyEndOfDemo.rewind();
      musFoxyEndOfDemo.pause();
      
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
  }
  else if(gameState == 3)
  {
    //General Themes
    musMainMenu.rewind();
    musMainMenu.pause();
    
    //Unused Themes
    musCharSelect.rewind();
    musCharSelect.pause();
    musCodeMenu.rewind();
    musCodeMenu.pause();
    
    //Level Themes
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
    
    //BossFight Themes
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    
    //Victory Jingles
    musVictory.rewind();
    musVictory.pause();
    musFoxyVictory.rewind();
    musFoxyVictory.pause();
    
    //End of Demo Themes
    musEndOfDemo.rewind();
    musEndOfDemo.pause();
    musFoxyEndOfDemo.rewind();
    musFoxyEndOfDemo.pause();
  }
  else if(gameState == 4)
  {
    //General Themes
    musMainMenu.rewind();
    musMainMenu.pause();
    musGameOver.rewind();
    musGameOver.pause();
    musFoxyGameOver.rewind();
    musFoxyGameOver.pause();
    
    //Unused Themes
    musCharSelect.rewind();
    musCharSelect.pause();
    musCodeMenu.rewind();
    musCodeMenu.pause();
    
    //Level Themes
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
    
    //BossFight Themes
    musBossFight.rewind();
    musBossFight.pause();
    musPinchModeBossFight.rewind();
    musPinchModeBossFight.pause();
    
    //Victory Jingles
    musVictory.rewind();
    musVictory.pause();
    musFoxyVictory.rewind();
    musFoxyVictory.pause();
  }
  else if(gameState == 5)
  {
    if(soundTestPlay == true)
    {
      if(soundTestID == 0)
      {
        //General Themes
        ///musMainMenu.rewind();
        ///musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 1)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        ///musCharSelect.rewind();
        ///musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 2)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        ///musCodeMenu.rewind();
        ///musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 3)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        ///musMrCloudStage.rewind();
        ///musMrCloudStage.pause();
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 4)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        musMrCloudStage.rewind();
        musMrCloudStage.pause();
        ///musShinyaStage.rewind();
        ///musShinyaStage.pause();
        musInskiStage.rewind();
        musInskiStage.pause();
        musFoxyStage.rewind();
        musFoxyStage.pause();
        musMarisaStage.rewind();
        musMarisaStage.pause();
        musSakuyaStage.rewind();
        musSakuyaStage.pause();
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 5)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        musMrCloudStage.rewind();
        musMrCloudStage.pause();
        musShinyaStage.rewind();
        musShinyaStage.pause();
        ///musInskiStage.rewind();
        ///musInskiStage.pause();
        musFoxyStage.rewind();
        musFoxyStage.pause();
        musMarisaStage.rewind();
        musMarisaStage.pause();
        musSakuyaStage.rewind();
        musSakuyaStage.pause();
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 6)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        musMrCloudStage.rewind();
        musMrCloudStage.pause();
        musShinyaStage.rewind();
        musShinyaStage.pause();
        musInskiStage.rewind();
        musInskiStage.pause();
        ///musFoxyStage.rewind();
        ///musFoxyStage.pause();
        musMarisaStage.rewind();
        musMarisaStage.pause();
        musSakuyaStage.rewind();
        musSakuyaStage.pause();
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 7)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        musMrCloudStage.rewind();
        musMrCloudStage.pause();
        musShinyaStage.rewind();
        musShinyaStage.pause();
        musInskiStage.rewind();
        musInskiStage.pause();
        musFoxyStage.rewind();
        musFoxyStage.pause();
        ///musMarisaStage.rewind();
        ///musMarisaStage.pause();
        musSakuyaStage.rewind();
        musSakuyaStage.pause();
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 8)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        ///musSakuyaStage.rewind();
        ///musSakuyaStage.pause();
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 9)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        ///musBossFight.rewind();
        ///musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 10)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        ///musPinchModeBossFight.rewind();
        ///musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 11)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        ///musVictory.rewind();
        ///musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 12)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        ///musFoxyVictory.rewind();
        ///musFoxyVictory.pause();
      }
      else if(soundTestID == 13)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        ///musGameOver.rewind();
        ///musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 14)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        ///musFoxyGameOver.rewind();
        ///musFoxyGameOver.pause();
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
      }
      else if(soundTestID == 15)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
        ///musMrCloudStage.rewind();
        ///musMrCloudStage.pause();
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
        
        //End of Demo Themes
        ///musEndOfDemo.rewind();
        ///musEndOfDemo.pause();
        musFoxyEndOfDemo.rewind();
        musFoxyEndOfDemo.pause();
      }
      else if(soundTestID == 16)
      {
        //General Themes
        musMainMenu.rewind();
        musMainMenu.pause();
        musGameOver.rewind();
        musGameOver.pause();
        musFoxyGameOver.rewind();
        musFoxyGameOver.pause();
        
        //Unused Themes
        musCharSelect.rewind();
        musCharSelect.pause();
        musCodeMenu.rewind();
        musCodeMenu.pause();
        
        //Level Themes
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
        
        //BossFight Themes
        musBossFight.rewind();
        musBossFight.pause();
        musPinchModeBossFight.rewind();
        musPinchModeBossFight.pause();
        
        //Victory Jingles
        musVictory.rewind();
        musVictory.pause();
        musFoxyVictory.rewind();
        musFoxyVictory.pause();
        
        //End of Demo Themes
        musEndOfDemo.rewind();
        musEndOfDemo.pause();
        ///musFoxyEndOfDemo.rewind();
        ///musFoxyEndOfDemo.pause();
      }
    }
    else
    {
      //General Themes
      musMainMenu.rewind();
      musMainMenu.pause();
      musGameOver.rewind();
      musGameOver.pause();
      musFoxyGameOver.rewind();
      musFoxyGameOver.pause();
      
      //Unused Themes
      musCharSelect.rewind();
      musCharSelect.pause();
      musCodeMenu.rewind();
      musCodeMenu.pause();
      
      //Level Themes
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
      
      //BossFight Themes
      musBossFight.rewind();
      musBossFight.pause();
      musPinchModeBossFight.rewind();
      musPinchModeBossFight.pause();
      
      //Victory Jingles
      musVictory.rewind();
      musVictory.pause();
      musFoxyVictory.rewind();
      musFoxyVictory.pause();
      
      //End of Demo Themes
      musEndOfDemo.rewind();
      musEndOfDemo.pause();
      musFoxyEndOfDemo.rewind();
      musFoxyEndOfDemo.pause();
      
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
  }
}
