class Hero
{
  PVector location;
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
    // I plan on changing this but for now, just an ellipse
    fill(0,255,255);
    ellipse(location.x,location.y,20,20);
  }
    
  
}
