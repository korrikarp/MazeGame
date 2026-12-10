class Hero
{
  float HeroMovementSpeed = 3;
  float HeroSize =20;
  int   TotalNumberOfKeys =0;
  
  PVector location;
  PVector BonkLocation;
  Hero()
  {
     location = new PVector(0,0);
  }
  
  // this will be used to reset the position of the hero when the game restarts
  void SetPosition(float x, float y)
  {
    location.x = x;
    location.y = y;    
  } 
  
  void Draw()
  {
    //Hero
    //Head
    fill(167, 142, 115);
    rect(location.x, location.y, location.x+13, location.y+11);
    //Body
    fill(74, 116, 142);
    rect(location.x+3,  location.y+11, location.x+11, location.y+17);
    //Leg 1
    fill(91, 73, 131);
    rect(location.x+3, location.y+17, location.x+6, location.y+20);
    //Leg 2
    rect(location.x+8, location.y+17, location.x+11, location.y+20);
    
    //Hair
    fill(80, 69, 52);
    rect(location.x, location.y, location.x+13, location.y+4);
    //Eye 1
    fill(0);
    rect(location.x, location.y+5, location.x+6, location.y+8);
    //Eye 2
    rect(location.x+8, location.y+5, location.x+13, location.y+8);
  }
    
  
}
