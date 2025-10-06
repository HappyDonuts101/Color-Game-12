void gameover() {
  background(red);
  fill(0);
  textSize(60);
  textAlign(CENTER, CENTER);
  text("You Lost!", width/2, height/2.5);
  text("Your Score:" + score, width/2, height/2);
  text("High Score:" + highScore, width/2,height/2+67); 
}
