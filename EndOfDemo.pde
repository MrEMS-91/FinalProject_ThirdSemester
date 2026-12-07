void EndOfDemo(){
  textAlign(CENTER);
  fill(255);
  textSize(150);
  text("THANKS FOR PLAYING", width/2, (height/5)*1);
  textSize(60);
  text("You've Reached The End of the Demo", width/2, (height/5)*1.75);
  text("But NOT the End of the Story", width/2, (height/5)*2.15);
  textAlign(LEFT);
  textSize(30);
  text("New Content Will be added on the Final Version of the Game, like:", 60, (height/5)*2.6);
  text("* New Levels", 120, (height/5)*3);
  text("* New Bosses", 120, (height/5)*3.25);
  text("* A Revamped Soundtrack", 120, (height/5)*3.5);
  text("* Extra Content", 120, (height/5)*3.75);
  text("And a little MORE! (Maybe)", 120, (height/5)*4);
  textAlign(CENTER);
  textSize(60);
  text("Back to Main Menu [Press O]", width/2, (height/5)*4.5);
  
  fill(0, a);
  if(a != 0){
    a -= 15;
  }
  rect(0, 0, width, height);
}
