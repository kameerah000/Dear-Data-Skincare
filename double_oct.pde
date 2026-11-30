class DoubleOct {
  int MRapplied;  //morning routine no. of products applied
  String feeling;  //feeling of the day
  color feelingColour;  //colour determined by feeling of the day
  int NRapplied;  //night routine no. of products applied
  color NRcolour;  //colour determined by night routine no. products applied
  float rank;  //rank of the feekling / how strong te feeling was
  
  PVector posA;
  PVector posB;
  PVector posC;
  PVector posD;

  DoubleOct() {
    posA = new PVector(100, 100, 0.5);  //center (100,100) size/mag 0.5
    posC = new PVector(300, 300, 0.4);
    posD = new PVector(200, 220, 0.3);
    feeling = "";
  }

  void draw() {
    MRapplied = 1;
    setFeeling("Happy");
    rank = 6;
    setNRapplied(2);
    doubleOctagon(posA.x, posA.y, posA.z);
    
    MRapplied = 3;
    setFeeling("proud");
    rank = 9;
    setNRapplied(0);
    doubleOctagon(posC.x, posC.y, posC.z);
    
    MRapplied = 0;
    setFeeling("Neutral ");
    rank = 0;
    setNRapplied(1);
    doubleOctagon(posD.x, posD.y, posD.z);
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
  
  void setFeeling(String newFeeling) {
    feeling = newFeeling;
    decideFeelingColour();
  }
  
  void decideFeelingColour() {
    if (feeling.trim().equalsIgnoreCase("Happy")) {
      feelingColour = color(180, 24, 160);  //dark violet
    } 
    else if(feeling.trim().equalsIgnoreCase("Sad")) {
      feelingColour = color(25,116,28);  //dark green
    }
    else if(feeling.trim().equalsIgnoreCase("Annoyed")) {
      feelingColour = color(180,24,34);  //dark red
    }
    else if(feeling.trim().equalsIgnoreCase("Proud")) {
      feelingColour = color(180,84,24);  //dark orange
    }
    else if(feeling.trim().equalsIgnoreCase("frustrated")) {
      feelingColour = color(89,116,23);  //dark olive
    }
    else if(feeling.trim().equalsIgnoreCase("Neutral")) {
      feelingColour = color(24,140,180);  //dark teal blue
    }
    else {
      feelingColour = color(255);
    }
  }
  
  void setNRapplied(int a) {
    NRapplied = a;
    decideNRcolour();
  }
  
  void decideNRcolour() {
    if (NRapplied == 0) {
      NRcolour = color(255);  //white
    }
    else if (NRapplied == 1) {
      NRcolour = color(0);  //black
    }
    else if (NRapplied >= 2) {
      NRcolour = color(187,224,237);  //light blue
    }
    else {
      NRcolour = color(255,0,0);  //red
      println("There is a mistake in determining the clour for left side oct");
    }
  }

  void leftBelowDoubleOctagon(float x, float y, float z) {
    fill(NRcolour);
    leftHalfOctagon(x, y, z);
    fill(feelingColour);
    rightHalfOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x-106*z, y+106*z, z);
    fill(182, 255, 0);  //neonGreen from dd v2 coloirs
    fullOctagon(x-106*z, y+106*z, z*0.9*(rank/10));
  }

  void rightBelowDoubleOctagon(float x, float y, float z) {
    fill(NRcolour);
    leftHalfOctagon(x, y, z);
    fill(feelingColour);
    rightHalfOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x+106*z, y+106*z, z);
    fill(182, 255, 0);  //neonGreen from dd v2 coloirs
    fullOctagon(x+106*z, y+106*z, z*0.9*(rank/10));
  }

  void verticalDoubleOctagon(float x, float y, float z) {
    fill(NRcolour);
    leftHalfOctagon(x, y, z);
    fill(feelingColour);
    rightHalfOctagon(x, y, z);

    fill(NRcolour);
    fullOctagon(x, y+151*z, z);
    fill(182, 255, 0);  //neonGreen from dd v2 coloirs
    fullOctagon(x, y+151*z, z*0.9*(rank/10));
  }

  void horizontalDoubleOctagon(float x, float y, float z) {
    fill(NRcolour);
    leftHalfOctagon(x, y, z);
    fill(feelingColour);
    rightHalfOctagon(x, y, z);

    fill(feelingColour);
    fullOctagon(x+151*z, y, z);
    fill(182, 255, 0);  //neonGreen from dd v2 coloirs
    fullOctagon(x+151*z, y, z*0.9*(rank/10));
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
}
