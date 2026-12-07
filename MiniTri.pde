class MiniTri {
  float xPos;
  float yPos;
  float zPos;

  String mSuncream;
  String extraSun;
  int totalSun;
  color MScolour;
  color EScolour;
  
  int total;

  MiniTri() {  //just naming some starting values -will change according to data file
    xPos=250;
    yPos=150;
    zPos=0.45;
    mSuncream = "no";
    extraSun = "no";
  }

  void draw() {
    decideTriColour();  //decides on colour for main triangle depeding on if used suncream in morning routine or not
    decideOutlineColour();
    
    
    float vibrate = total;  //how far it can vibrate
    float t = frameCount*0.2;  //how fast it moves
    float dx = map(noise(xPos, yPos, t), 0, 1, -vibrate, vibrate);  //for a more smoother transition
    float dy = map(noise(yPos, xPos, t+100), 0, 1, -vibrate, vibrate);
    miniTriangles(xPos+dx, yPos+dy, zPos);
  }

  void miniTriangles(float x, float y, float z) {
    strokeWeight(1);
    stroke(0);  //black
    fill(MScolour);
    triangle(x-138*z, y-100*z, x-115*z, y-30*z, x-160*z, y-30*z);
    miniCircles(x, y, z);
    stroke(EScolour);
    strokeWeight(3);
    noFill();
    triangle(x-138*z, y-60*z, x-110*z, y-90*z, x-100*z, y-50*z);
  }

  void decideTriColour() {
    if (mSuncream.trim().equalsIgnoreCase("Yes")) {
      MScolour = color(255, 0, 183);  //hot pink
    } else if (mSuncream.trim().equalsIgnoreCase("No")) {
      MScolour = color(0, 0, 255);  //bright night blue
    } else {
      MScolour = color(255);  //white
      println("Something went wrong");
    }
  }

  void decideOutlineColour() {
    if (extraSun.trim().equalsIgnoreCase("Yes")) {
      EScolour = color(255, 0, 0);  //bright red
    } else if (extraSun.trim().equalsIgnoreCase("No")) {
      EScolour = color(0);  //black
    } else {
      EScolour = color(255);  //white
      println("Something went wrong");
    }
  }

  void miniCircles(float x, float y, float z) {  //will depend on total use of suncream
    fill(255);
    noStroke();
    for (int i=0; i<totalSun; i++) {
      int a = 9;
      circle(x-138*z, y-(38*z)-a*i*z, 7*z);
    }
  }
}
