class Monster
{
    // StartLocation is a vector we will use to reset this monster intial location
    PVector StartLocation;
    float  MonsterSize=20;
    PVector location;
    PVector velocity;
    PVector acceleration;
    int LastAccelTime=0;
    boolean IsAggressive=false;
    int PreviousAggressionTime=0;
    int AggressTime=3000;
    float RegularMovement=0.5;
    float AggressMovement=2.0;
    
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
     location = StartLocation.copy();

    // reset velocity
    velocity.x = 0.0;
    velocity.y = 0.0;
    
     // reset the accelerations
     acceleration.x=0.0;
     acceleration.y=0.0;     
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
      // the first time the monster move you have to pick a direction
      if (velocity.x==0.0 && velocity.y==0.0)
      {
        PickDirection();
      }

      // check to see if the monster is aggressive because of a bonk noise, and check the time to turn off the aggression
       if (IsAggressive)
       {
         if (millis() - PreviousAggressionTime >= AggressTime)
         {
           IsAggressive=false;
         }
         else
         {
            // compare the monster location to the hero bonk location and set a direction vector and acceleration
            float tempx = location.x - hero.BonkLocation.x;
            float tempy = location.y - hero.BonkLocation.y;
          
            // if the hero position is great the temps will be negatives so multiple by -1          
            if (tempx<0)
            {
              tempx = tempx * -1;            
            }            
            if (tempy<0)
            {
              tempy = tempy * -1;              
            }
            
            // if the monster distance to hero X is greater than the distance to hero Y, then we need to move the monster, left or right 
            if (tempx >= tempy)
            {
              if (location.x > hero.BonkLocation.x)
              {
                velocity.x = AggressMovement*-1;
                velocity.y = 0.0;    
                acceleration.x=-0.1;
                acceleration.y=0.0;
              }
              else
              {
                velocity.x = AggressMovement;
                velocity.y = 0.0;
                acceleration.x=0.1;
                acceleration.y=0.0;
              }
            }
            // the monster distance to hero Y is greater than the distance to hero X, then we need to move the monster, up or down
            else
            {
              if (location.y > hero.BonkLocation.y)
              {
                velocity.x = 0.0;
                velocity.y = AggressMovement*-1;
                acceleration.x=0.0;
                acceleration.y=-0.1;
              }
              else
              {
                velocity.x = 0.0;
                velocity.y = AggressMovement;
                acceleration.x=0.0;
                acceleration.y=0.1;
              }
            }
         }
       } 
      velocity.add(acceleration);
      location.add(velocity);
      if (DidYouHitTheMaze(location.x, location.y, MonsterSize))
      {
        IsAggressive=false;
        acceleration.x=0.0;
        acceleration.y=0.0;        
        location.sub(velocity);
        PickDirection();
      }
    }
    
    void PickDirection()
    {
        // if you are not moving, pick a random direction and set the velocity accordingly
        int direction = (int)random(1,4);
        
       if (direction == 1)    // moving up
       {
         velocity.x = 0.0;
         velocity.y = RegularMovement*-1;
       }
       else if (direction == 2) // moving left
       {
          velocity.x = RegularMovement;
          velocity.y = 0.0;
       }
       else if (direction == 3) // moving down
       {
         velocity.x = 0.0;
         velocity.y = RegularMovement;
       }
       else if (direction == 4) // moving right
       {
          velocity.x = RegularMovement*1;
          velocity.y = 0.0;
       }
           
    }
}
