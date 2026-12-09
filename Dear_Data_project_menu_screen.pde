PImage img;
PFont myFont;
int screen = 0;

// Button settings
int btnX = 1364 / 2;   // center x
int btnY = 600;        // center y (now visible on screen)
int btnW = 250;
int btnH = 80;

void setup() {
  size(1364, 768);
  myFont = createFont("Impact", 40);
  img = loadImage("Data.gif");
}

void draw() {
  image(img, 0, 0, width, height);

  textFont(myFont);
  fill(255);
  textAlign(CENTER);

  if (screen == 0) {
    // Main title
    textSize(65);
    text("Kash's Dear Data Project", width/2, height/4);

    // Subtitle
    textSize(45);
    text("Choose from the following", width/2, height/2);

    // Button
    rectMode(CENTER);
    fill(0);
    rect(btnX, btnY, btnW, btnH);

    fill(255);
    textSize(30);
    textAlign(CENTER, CENTER);
    text("Data Visuals", btnX, btnY);
  }

  if (screen == 1) {
    fill(255);
    textSize(50);
    textAlign(CENTER, CENTER);
    text("Under Maintenance", width/2, height/2);
  }
}

void mousePressed() {
  if (screen == 0 &&
      mouseX > btnX - btnW/2 && mouseX < btnX + btnW/2 &&
      mouseY > btnY - btnH/2 && mouseY < btnY + btnH/2) {
    screen = 1;
  }
}
