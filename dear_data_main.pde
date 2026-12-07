//NOTE THAT THE TRIANGLES AND THE OCTAGONS ITEMS ARE LINKED BY DATE BUT ARE 2 SEPERATE DATA POINTS 
//SO IN TOTAL I HAVE PRESENTED 56x2=112 DATA POINTS ON MY SKETCH

DoubleOct[] octagons;  //declare this variable is from this class
MiniTri[] triangles;

String[] rows;  //variable to store my data in rows
String [] item;  //variable to store the item/peice of data

String day;
String date;
String MRtime;  //morning routime time of application
int MRapplied;  //morning routine no. of products applied

String cleanser;
String toner;
String serum;
String moisturiser;

String mSuncream;  //suncream used in morning routine?
color MScolour;  //colour depends on use of suncream in morning routine
String extraSun;  //any extra use of suncream?
color EScolour;
int totalSun;  //total no. of times suncream applied in the day

String feeling;  //feeling of the day
color feelingColour;  //colour determined by feeling of the day
float rank;  //rank of the feekling / how strong te feeling was
String NRtime;  //time of night routine application
int NRapplied;  //night routine no. of products applied
color NRcolour;  //colour determined by night routine no. products applied

void setup() {
  size(1350, 800, P3D);  //3d sketch
  rows = loadStrings("skincare data v4.csv");  //adding my data collected

  octagons = new DoubleOct[rows.length];
  triangles = new MiniTri[rows.length];

  for (int i=1; i<rows.length; i++) {
    octagons[i] = new DoubleOct();  //need to intialise this DoubleOct called octagons
    triangles[i] = new MiniTri();
    
    item = split(rows[i], ",");  //splits the rows into the items i want
    
    octagons[i].MRapplied = int(item[3]);
    octagons[i].feeling = item[11];
    octagons[i].rank = float(item[12]);
    octagons[i].NRapplied = int(item[14]);
    octagons[i].day = item[0];
    octagons[i].date = item[1];
    octagons[i].cleanser = item[4];
    octagons[i].toner = item[5];
    octagons[i].serum = item[6];
    octagons[i].moisturiser = item[7];
    
    triangles[i].mSuncream = item[8];
    triangles[i].extraSun = item[9];
    triangles[i].totalSun = int(item[10]);
    triangles[i].total=int(item[3])+int(item[10])+int(item[12])+int(item[14]);
    
    int n = i-1;  //to size the items
    int column = n%10;
    int row = n/10;
    
    octagons[i].xPos = 70+column*132;
    octagons[i].yPos = 40+row*132;
    triangles[i].xPos = 85+column*132;
    triangles[i].yPos = 45+row*132;
  }
}

void draw() {
  background(240);
  if (keyPressed) {
    background(20);  //black
  }

  for (int i=1; i<rows.length; i++) {
    octagons[i].draw();
    triangles[i].draw();
    
    if (keyPressed) {
      octagons[i].drawDate();  //draws the date optop
    }
  }
  
}
