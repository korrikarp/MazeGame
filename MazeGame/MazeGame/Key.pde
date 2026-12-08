class Key
{
   PVector location;
   int keyColour;
   
   Key(int colour)
   {
     keyColour = colour;
     location = new PVector(0,0);
   }
      
   void Draw()
   {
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
      ellipse(location.x,location.y,20,20);     
   }  
}
