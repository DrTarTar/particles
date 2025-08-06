int numPar = 10000;
Particle[] particles;

void setup(){
  //size(800,800);
  fullScreen();
  particles = new Particle[numPar];
  
  float angle = 0;
  float angleIncrement = TWO_PI / numPar;
  
  for (int i = 0; i < numPar; i++){  // Change &lt; to <
    float xPos = width / 2 + cos(angle) * 100;
    float yPos = height / 2 + sin(angle) * 100;
    particles[i] = new Particle(xPos, yPos);
    angle += angleIncrement;
  }
}

void draw(){
  background(0);
  for (Particle p : particles){
    if (mousePressed) p.applyRandomForce();
    p.update();
    p.display();
  }
}

class Particle{
    float x, y, speedX, speedY;
    Particle(float x, float y){
    this.x = x;
    this.y = y;
    this.speedX = 0;
    this.speedY = 0;
  }
  void display(){ 
    stroke(255);
    strokeWeight(2);
    noFill();
    point(x,y);
  }
  void update(){ 
    x += speedX;
    y += speedY;
  }
  void applyRandomForce(){
    speedX += random(-1,1);
    speedY += random(-1,1);
  }
}
