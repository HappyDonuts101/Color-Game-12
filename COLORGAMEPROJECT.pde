import processing.sound.*;

//Music Variables
SoundFile Music;
SoundFile Success;
SoundFile Failure;


//Text Variables
PFont font;


//GIF Variables
PImage[] gif;
int numberOfFrames;
int f;


//Mode Variables
int mode;
final int INTRO = 0;
final int GAME = 1;
final int PAUSE = 2;
final int GAMEOVER = 3;

//Score Variables
int highScore = 0;
int score = 0;

//Timer Variables
int reset;
int timelimit = 67;

int currentC;
int currentW;

//COLOR PALLETE-----------------------------------------------
color black = #000000;
color lightblue = #bde0fe;
color grey = #e5e5e5;
color white = #FFFFFF;
color gold = #ffb703;
color dblue= #03045e;
color red = #c1121f;
color blue = #bde0fe;
color green = #a7c957;
color lgrey = #e5e6e4;
color pink = #ffc8dd;
color yellow = #ffd60a;
color brown = #99582a;
color orange = #fe7f2d;

//TARGET VARIABLES-------------------------------------------
color[] colors = {dblue, red, green, grey, pink, yellow, brown, orange};
String[] words = {"BLUE", "RED", "GREEN", "GREY", "PINK", "YELLOW", "BROWN", "ORANGE"};

void setup() {
  size(800, 800);
  textAlign(CENTER, CENTER);
  rectMode(CENTER);
  mode = INTRO;


  //Gif
  numberOfFrames = 18;
  gif = new PImage[numberOfFrames];

  int i = 0;
  while (i<numberOfFrames) {
    gif[i] = loadImage("frame_"+ i + "_delay-0.04s.gif");
    i=i+1;
  }


  //Font
  font = loadFont("ComicSansMS-Bold-48.vlw");
  textFont(font);

  //Music
  Music   = new SoundFile(this, "MUSIC.mp3");
  Success = new SoundFile(this, "SUCCESS.wav");
  Failure = new SoundFile(this, "FAILURE.wav");
  
   
}

void draw() {

  //MODE Framework
  if (mode==INTRO) {
    score = 0;

    if (!Music.isPlaying()) { 
      Music.loop();
    }
    intro();
    drawButton();
  } else if (mode==GAME) {
    Music.stop();
    game();
  } else if (mode==GAMEOVER) {

    gameover();
    drawButton();
  } else {
    println("Mode Error") ;
  }
}
