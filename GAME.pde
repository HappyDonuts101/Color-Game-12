void game() {
  background(255);

  stroke(0);
  fill(0);
  line(width/2, 0, width/2, height);

  textSize(40);
  textAlign(CENTER, CENTER);
  text("MATCH", width/4, 30);
  text("DON'T MATCH", width/1.33, 30);

  text("Score: " + score, width-100, 725);


  textSize(100);
  fill(colors[currentC]);
  text(words[currentW], width/2, height/2);

  //Timer Logic
  int timespent = frameCount - reset;
  int timeremaining = timelimit - timespent;

 if (timeremaining <= 0) {
    if (score > highScore) highScore = score;
    mode = GAMEOVER;
    Failure.play();
  }

  // Timer Bar
  fill(gold);
  rect(width/2, 750, timeremaining * 5, timeremaining); 
}

//50/50 Puzzle
void Puzzle50() {

  reset = frameCount;
  currentC = (int) random(0, 8);
  boolean matching = (random(0, 1)<0.5);

  if (matching==true) {
    currentW = currentC;
  } else {
    currentW=(int) random(0, 8);
    while (currentW==currentC) {

      currentW = (int) random(0, 8);
    }
  }
}
