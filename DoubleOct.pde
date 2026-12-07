class DoubleOct {

  float xPos;
  float yPos;
  float zPos;

  String day;
  String date;
  int MRapplied;
  String feeling;
  float rank;
  int NRapplied;
  color feelingColour;
  color NRcolour;
  String cleanser;
  String toner;
  String serum;
  String moisturiser;

  float angle;
  float c=0;


  DoubleOct() {  //just naming some starting values -will change according to data file
    xPos=250;
    yPos=150;
    zPos=0.35;
    MRapplied = 0;
    feeling = "happy";
    rank = 7;
    NRapplied = 1;
  }

  void draw() {
    decideFeelingColour();
    decideNRcolour();
    doubleOctagon(xPos, yPos, zPos);
  }

  void leftHalfOctagon(float a, float b, float c) {
    noStroke();
    beginShape();
    vertex(a-30*c, b-75*c);
    vertex(a-75*c, b-30*c);
    vertex(a-75*c, b+30*c);
    vertex(a-30*c, b+75*c);
    vertex(a+30*c, b+75*c);
    endShape(CLOSE);
  }

  void rightHalfOctagon(float a, float b, float c) {
    noStroke();
    beginShape();
    vertex(a-30*c, b-75*c);
    vertex(a+30*c, b+75*c);
    vertex(a+75*c, b+30*c);
    vertex(a+75*c, b-30*c);
    vertex(a+30*c, b-75*c);
    endShape(CLOSE);
  }

  void fullOctagon(float a, float b, float c) {
    noStroke();
    beginShape();
    vertex(a-30*c, b-75*c);
    vertex(a-75*c, b-30*c);
    vertex(a-75*c, b+30*c);
    vertex(a-30*c, b+75*c);
    vertex(a+30*c, b+75*c);
    vertex(a-30*c, b-75*c);
    vertex(a+30*c, b+75*c);
    vertex(a+75*c, b+30*c);
    vertex(a+75*c, b-30*c);
    vertex(a+30*c, b-75*c);
    endShape(CLOSE);
  }

  void decideFeelingColour() {
    if (feeling.trim().equalsIgnoreCase("Happy")) {
      feelingColour = color(180, 24, 160);  //dark violet
    } else if (feeling.trim().equalsIgnoreCase("Sad")) {
      feelingColour = color(25, 116, 28);  //dark green
    } else if (feeling.trim().equalsIgnoreCase("Annoyed")) {
      feelingColour = color(180, 24, 34);  //dark red
    } else if (feeling.trim().equalsIgnoreCase("Proud")) {
      feelingColour = color(180, 84, 24);  //dark orange
    } else if (feeling.trim().equalsIgnoreCase("frustrated")) {
      feelingColour = color(89, 116, 23);  //dark olive
    } else if (feeling.trim().equalsIgnoreCase("Neutral")) {
      feelingColour = color(24, 140, 180);  //dark teal blue
    } else {
      feelingColour = color(255);
      println("Something went wrong");
    }
  }

  void decideNRcolour() {
    if (NRapplied == 0) {
      NRcolour = color(255);  //white
    } else if (NRapplied == 1) {
      NRcolour = color(0);  //black
    } else if (NRapplied >= 2) {
      NRcolour = color(187, 224, 237);  //light blue
    } else {
      NRcolour = color(255, 0, 0);  //red
      println("There is a mistake in determining the clour for left side oct");
    }
  }

  void decideRotation() {
    if (day.trim().equalsIgnoreCase("Monday")) {
      angle = 0;
    } else if (day.trim().equalsIgnoreCase("Tuesday")) {
      angle = PI/4;
    } else if (day.trim().equalsIgnoreCase("Wednesday")) {
      angle = PI/2;
    } else if (day.trim().equalsIgnoreCase("Thursday")) {
      angle = 3*PI/4;
    } else if (day.trim().equalsIgnoreCase("Friday")) {
      angle = PI;
    } else if (day.trim().equalsIgnoreCase("Saturday")) {
      angle = 5*PI/4;
    } else if (day.trim().equalsIgnoreCase("Sunday")) {
      angle = 3*PI/2;
    } else {
      angle=0;
      println("Something is wrong with the decideRotation method");
    }
  }

  void mainOctagon(float x, float y, float z) {
    //float angle=0;  //PI/4 //PI/2  //3*PI/4  //PI  //5*PI/4  //3*PI/2  //7*PI/4
    decideRotation();

    pushMatrix();
    translate(x, y);  //the center coordinated of my shape will now be considered 0,0
    rotate(angle);
    fill(NRcolour);
    leftHalfOctagon(0, 0, z);
    fill(feelingColour);
    rightHalfOctagon(0, 0, z);
    popMatrix();
  }

  void leftBelowDoubleOctagon(float x, float y, float z) {
    mainOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x-106*z, y+106*z, z);
    glowOctagon(x-106*z, y+106*z, (0.9*(rank/10))*z);
  }

  void rightBelowDoubleOctagon(float x, float y, float z) {
    mainOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x+106*z, y+106*z, z);
    glowOctagon(x+106*z, y+106*z, (0.9*(rank/10))*z);
  }

  void verticalDoubleOctagon(float x, float y, float z) {
    mainOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x, y+151*z, z);
    glowOctagon(x, y+151*z, (0.9*(rank/10))*z);
  }

  void horizontalDoubleOctagon(float x, float y, float z) {
    mainOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x+151*z, y, z);
    glowOctagon(x+151*z, y, (0.9*(rank/10))*z);
  }

  void doubleOctagon(float x, float y, float z) {
    if (MRapplied == 0) {
      leftBelowDoubleOctagon(x, y, z);
    } else if (MRapplied == 1) {
      verticalDoubleOctagon(x, y, z);
    } else if (MRapplied == 2) {
      rightBelowDoubleOctagon(x, y, z);
    } else if (MRapplied >= 3) {
      horizontalDoubleOctagon(x, y, z);
    } else {
      println("There is a mistake somewhere");
    }
  }

  void glowOctagon(float x, float y, float z) {  //want to make the neon green octagon glow for mystic vibe?
    for (int i=6; i>0; i--) {
      fill(182, 255, 0, 100);  //neon green but with transparency 100
      fullOctagon(x, y, (1+i*0.012/0.6)*z);  //bigger copies, largest first
    }
    
    //need 'change' to make the colour move more gradually into the next and back
    float change = abs(sin(c));  //the range for this is 0-1 as abs gets rid of the negative range
    color neonGreen = color(182, 255, 0);
    color hotPink = color(255, 0, 183);
    
    if (cleanser.trim().equalsIgnoreCase("Yes") && toner.trim().equalsIgnoreCase("Yes") && serum.trim().equalsIgnoreCase("Yes") && moisturiser.trim().equalsIgnoreCase("Yes")) {  
      fill(lerpColor(neonGreen, hotPink, change));
    }
    else {
      fill(182, 255, 0);  //solid neon green
    }
    fullOctagon(x, y, z);
    
    c=c+0.025;  //not too fast and not too slow
    
    if (rank == 0) {  //if rank=0 there will be no mini octagon inside bigger one so looks a little plain so made this
      fill(255, 217, 0); //bright yellow
      ellipse(x+151*z, y,5,20);
    }
  }

  void drawDate() {
    fill(255);  //white
    textSize(11);
    textAlign(CENTER, BOTTOM);
    text(date, xPos, yPos-28);  //higher than the y coordinate of the octagon
  }
}
