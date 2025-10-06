void mouseReleased() {
  if (mode==GAME) {
    boolean check = (currentW==currentC);

    boolean playerGuess = (mouseX<width/2);
    if (check == playerGuess) {
       Puzzle50();
      score = score + 1;
      Success.play();
     
    } else {
      Failure.play();
      
      
       mode=GAMEOVER;
     
       
    }
  }

  if (dist(mouseX, mouseY, 700, 700) < 40) {
    if (mode == INTRO || mode == GAMEOVER) {
      mode = GAME;
      score = 0;
      Puzzle50();
      
    }
  }
}
