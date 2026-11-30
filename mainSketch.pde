int applied;  //number of suncream applications
DoubleOct octagons;  //declare this variable is from this class

void setup() {
  size(400, 400);
  octagons = new DoubleOct();  //need to intialise this DoubleOct called octagons
}
void draw() {
  noLoop();
  background(240);
  octagons.draw();  //call the draw method from the DoubleOct class 
  
}
