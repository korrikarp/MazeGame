class Monster
{
    // StartLocation is a vector we will use to reset this monster intial location
    PVector StartLocation;
    PVector location;
    PVector velocity;
    PVector acceleration;
    int LastAccelTime=0;
    
    Monster(float x, float y)
    {
      StartLocation = new PVector(x,y);
      location = new PVector(0,0);
      velocity = new PVector(0,0);
      acceleration = new PVector(0,0);
      
    }
    
   void ResetPosition()
   {
     // set the current location back to the start location
     location = StartLocation;         
   } 
    
    void Draw()
    {       
      fill(0,128,0);    
      ellipse(location.x,location.y,20,20);     
    }
  
  
}
