void GameOver(){
  textAlign(CENTER);
  fill(255, 0, 0);
  textSize(180);
  text("GAME OVER", width/2, (height/5)*1.5);
  textSize(60);
  fill(255, 247, 3);
  text("HIGH SCORE: " + highScore, width/2, (height/5)*2.15);
  fill(255);
  text("YOUR SCORE: " + score, width/2, (height/5)*2.5);
  
  if(score >= highScore)
  {
    fill(255, 247, 3);
    highScore = score;
    text("NEW HIGH SCORE!", width/2, (height/5)*3.5);
  }
  text("Retry [Press K]    Back to Main Menu [Press O]", width/2, (height/5)*4.5);
  
  //Transition
  fill(255, 0, 0, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
