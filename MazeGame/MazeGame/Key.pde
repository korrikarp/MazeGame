class Key
{
   PVector location;
   int keyColour;
   boolean IsKeyTaken = false;
   
   Key(int colour)
   {
     keyColour = colour;
     location = new PVector(0,0);
   }
      
   void Draw()
   {
     if (IsKeyTaken)
       return;
       
      // red key
      if (keyColour == 1)
      {        
        fill(255,0,0);
      }
      // green key
      else if (keyColour == 2)
      {              
        fill(0,255,0);                
      }
      // blue key
      else
      {
         fill(0,0,255);
      }      
        //Key
        ellipse(location.x+5, location.y, 10, 10);
        rect(location.x+3, location.y+3, location.x+7, location.y+15);
        rect(location.x, location.y+13, location.x+7, location.y+15);
        rect(location.x, location.y+10, location.x+7, location.y+12);   
     }  
     
     boolean DidYouCollide(float x, float y, float size)
     {
       // if the key has already been taken, you dont need to check
       if (IsKeyTaken)
         return false;
           
       if (x+size >= location.x && x <= location.x+size)
       {
         if ( (y+size >= location.y && y <= location.y+size))
         {
           // set that the key is taken so it is no longer drawn, and return true
           IsKeyTaken=true;
           return true;
         }
       }
       return false;              
     }
}
