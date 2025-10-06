void intro() {
  //Animated GIF
  image(gif[f], 0, 0, width, height);
  f=f+1;

  if (f==numberOfFrames) {
   f = 0; 
  }
  textSize(100);
  fill(red);
  text("COLOR THEORY", width/2, height/2);
}

void drawButton() {

  if (dist(700, 700, mouseX, mouseY) < 40) {
    stroke(255);
  } else {
    stroke(0);
  }
  strokeWeight(10);
  fill(gold);
  circle(700, 700, 80);
}
