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
      //Head
      fill(76, 131, 28);
      rect(location.x, location.y, location.x+13, location.y+11);
      //Body
      fill(91, 73, 131);
      rect(location.x+3,location.y+11, location.x+11, location.y+17);
      //Leg 1
      fill(80, 69, 52);
      rect(location.x+3, location.y+17, location.x+6, location.y+20);
      //Leg 2
      rect(location.x+8, location.y+17, location.x+11, location.y+20);
      
      //Eye 1
      fill(147, 23, 9);
      rect(location.x, location.y+5, location.x+6, location.y+8);
      //Eye 2
      rect(location.x+8, location.y+5, location.x+13, location.y+8);    
    }
    
    boolean DidYouCollide(float x, float y, float size)
    {
      if (x+size >= location.x && x <= location.x+size)
      {
        if ( (y+size >= location.y && y <= location.y+size))
        {
          return true;
        }
      }
      return false;              
    }
    
    void Move()
    {
      if (velocity.x==0.0 && velocity.y==0.0)
      {
        PickDirection();
      }
      location.add(velocity); 
    }
    
    void PickDirection()
    {
        // if you are not moving, pick a random direction and set the velocity accordingly
        int direction = (int)random(1,4);
        
        println("direction="+direction);
        
       if (direction == 1)    // moving up
       {
         velocity.x = 0.0;
         velocity.y = -0.5;
       }
       else if (direction == 2) // moving left
       {
          velocity.x = 0.5;
          velocity.y = 0.0;
       }
       else if (direction == 3) // moving down
       {
         velocity.x = 0.0;
         velocity.y = 0.5;
       }
       else if (direction == 4) // moving right
       {
          velocity.x = -0.5;
          velocity.y = 0.0;
       }
           
    }
  
}
