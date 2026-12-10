void CharStats()
{
  if(hardCore == false)
  {
    healthBoss = 50;
    
    if(charID == 0) //Mr Cloud
    {
      healthPlayer = 100;
      playerSpeedX = 10;
      playerSpeedY = 10;
    }
    else if(charID == 1) //Shinya
    {
      healthPlayer = 75;
      playerSpeedX = 12;
      playerSpeedY = 12;
    }
    else if(charID == 2) //Inski
    {
      healthPlayer = 50;
      playerSpeedX = 12;
      playerSpeedY = 12;
    }
    else if(charID == 3) //Foxy
    {
      healthPlayer = 30;
      playerSpeedX = 14;
      playerSpeedY = 14;
    }
    else if(charID == 4 || charID == 5) //Marisa & Sakuya
    {
      healthPlayer = 50;
      playerSpeedX = 15;
      playerSpeedY = 15;
    }
  }
  else
  {
    healthPlayer = 10;
    healthBoss = 75;
    
    if(charID == 0) //Mr Cloud
    {
      playerSpeedX = 10;
      playerSpeedY = 10;
    }
    else if(charID == 1) //Shinya
    {
      playerSpeedX = 12;
      playerSpeedY = 12;
    }
    else if(charID == 2) //Inski
    {
      playerSpeedX = 12;
      playerSpeedY = 12;
    }
    else if(charID == 3) //Foxy
    {
      playerSpeedX = 14;
      playerSpeedY = 14;
    }
    else if(charID == 4 || charID == 5) //Marisa & Sakuya
    {
      playerSpeedX = 15;
      playerSpeedY = 15;
    }
  }
}
