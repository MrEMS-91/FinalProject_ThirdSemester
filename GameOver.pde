void GameOver(){
  textAlign(CENTER);
  fill(255, 0, 0);
  textSize(120);
  text("GAME OVER", width/2, (height/5)*2);
  textSize(60);
  fill(255);
  text("Retry [Press K]    Back to Main Menu [Press O]", width/2, (height/5)*4.5);
  
  //Transition
  fill(255, 0, 0, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
