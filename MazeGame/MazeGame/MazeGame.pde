// Global Variables

boolean GameIsRunning = true;


// Making ArrayList of the maze block, and the monsters, keys
ArrayList<MazeBlock> Maze = new ArrayList<MazeBlock>();
ArrayList<Monster> Monsters = new ArrayList<Monster>();
ArrayList<Key> Keys = new ArrayList<Key>(); 

// Make a Hero
Hero hero = new Hero(); 


void setup() 
{
  size(400, 400);
  rectMode(CORNERS);

  // Add mazeblocks to create the maze used in draw()
  Maze.add(new MazeBlock(60, 60, 140, 100));  
  Maze.add(new MazeBlock(180, 60, 220, 120));  
  Maze.add(new MazeBlock(260, 60, 340, 100));
  Maze.add(new MazeBlock(60, 140, 80, 240));
  Maze.add(new MazeBlock(320, 140, 340, 240));
  Maze.add(new MazeBlock(120, 160, 280, 200));
  Maze.add(new MazeBlock(180, 200, 220, 260));  
  Maze.add(new MazeBlock(60, 280, 140, 340));  
  Maze.add(new MazeBlock(180, 300, 220, 340));  
  Maze.add(new MazeBlock(260, 280, 340, 340));
  Maze.add(new MazeBlock(0, 0, 400, 20));
  Maze.add(new MazeBlock(0, 20, 20, 380));
  Maze.add(new MazeBlock(380, 20, 400, 380));
  Maze.add(new MazeBlock(0, 380, 400, 400));
  
  // add keys
  Keys.add(new Key(Keys.size()+1));
  Keys.add(new Key(Keys.size()+1));
  Keys.add(new Key(Keys.size()+1));

  // lets create 4 monsters 
  Monsters.add(new Monster(40,40));
  Monsters.add(new Monster(350,40));
  Monsters.add(new Monster(120,120));
  Monsters.add(new Monster(280,120));  
  Monsters.add(new Monster(110,250));
  Monsters.add(new Monster(300,250));

  
  ResetGame();
  
  println("If the keys don't work, restart the game");
}

void draw() 
{
  if (GameIsRunning)
  {
    background(170);
    noStroke(); 
    DrawMaze();
    hero.Draw();
    MoveHero();
    DrawKeys();
    DrawMonsters();
    MoveMonsters();
    CheckCollisions();
  }
}
void CheckCollisions()
{
  for (int loop=0;loop<Keys.size();loop++)
  {
    if(Keys.get(loop).DidYouCollide(hero.location.x,hero.location.y,hero.HeroSize))
    {
      // since we hit a hey, we increase the keycount
      hero.TotalNumberOfKeys++;      
    }
  } 
  
  // go through the monster array and call its checks, if you return true, call game over
  for (int loop=0;loop<Monsters.size();loop++)
  {
    if (Monsters.get(loop).DidYouCollide(hero.location.x,hero.location.y,hero.HeroSize))
    {
      GameOver();
    }
  } 
  
  
}

void MoveMonsters()
{  
  // go through the monster array and call their Draws
  for (int loop=0;loop<Monsters.size();loop++)
  {
    Monsters.get(loop).Move();
  }   
}

void DrawKeys()
{
  // go through the keys array and call their Draws
  for (int loop=0;loop<Keys.size();loop++)
  {
    Keys.get(loop).Draw();
  }  
}

void DrawMonsters()
{
  // go through the monster array and call their Draws
  for (int loop=0;loop<Monsters.size();loop++)
  {
    Monsters.get(loop).Draw();
  }  
}



void ResetGame()
{  
  // set Hero start positions;
  hero.SetPosition(350,350);
  hero.TotalNumberOfKeys =0;
  
  // Places Keys in the key array at locations that are NOT in the maze walls
  float tempx=0;
  float tempy=0;

  for (int loop=0;loop<Keys.size();loop++)
  {
    while (DidYouHitTheMaze(tempx,tempy,10))  
    {
       tempx = random(20,380);
       tempy = random(20,380);    
    }
    Keys.get(loop).location.x = tempx;
    Keys.get(loop).location.y = tempy;
    // note: we
    tempx = 0;
    tempy = 0;
  }
  
  // set Monster start positions;
  for (int loop=0;loop<Monsters.size();loop++)
  {    
    Monsters.get(loop).ResetPosition();
    Monsters.get(loop).IsAggressive=false;
    Monsters.get(loop).PreviousAggressionTime=0;    
  }
  
  for (int loop=0;loop<Keys.size();loop++)
  {
    Keys.get(loop).IsKeyTaken=false;
  } 

   GameIsRunning = true; 
}
void DrawMaze()
{
  fill(120);
  // loop through all the maze elements and draw their rect
  for (int loop=0;loop<Maze.size();loop++)
  {
       rect(Maze.get(loop).x1,Maze.get(loop).y1,Maze.get(loop).x2,Maze.get(loop).y2);
  }
  // if the hero does not have all 3 keys, then draw the lock door, else, 
  
  // now draw gate with the 3 coloured locks
  if (hero.TotalNumberOfKeys != 3)
  {
    fill(200);
    rect(180,0,220,20);
    fill(255,0,0);
    rect(187,10,193,16);
    fill(0,255,0);
    rect(196,10,203,16);
    fill(0,0,255);
    rect(206,10,212,16);
  }
  else
  {
    fill(170);
    rect(180,0,220,20);    
  }
}
void SetBonkAction()
{
  println("Bonk");     
  hero.BonkLocation = hero.location.copy();
  for (int loop=0;loop<Monsters.size();loop++)
  { 
    Monsters.get(loop).IsAggressive= true;
    Monsters.get(loop).PreviousAggressionTime=millis();    
  }

}
void MoveHero() 
{
  if (keyPressed)
  {
    if (key == 'w')
    {
      if (!DidYouHitTheMaze(hero.location.x,hero.location.y - hero.HeroMovementSpeed, hero.HeroSize))
      {
        hero.location.y = hero.location.y - hero.HeroMovementSpeed;
      }
      else
      {
        SetBonkAction();
      }
    }
    else if (key == 's') 
    {
      if (!DidYouHitTheMaze(hero.location.x,hero.location.y + hero.HeroMovementSpeed, hero.HeroSize))
      {
        hero.location.y = hero.location.y + hero.HeroMovementSpeed;
      }
      else
      {
        SetBonkAction();
      }
    }
    else if (key == 'a') 
    {
      if (!DidYouHitTheMaze(hero.location.x-hero.HeroMovementSpeed,hero.location.y, hero.HeroSize))
      {      
        hero.location.x = hero.location.x - hero.HeroMovementSpeed;
      }
      else
      {
        SetBonkAction();
      }      
    }
    else if (key == 'd') 
    {
      if (!DidYouHitTheMaze(hero.location.x+hero.HeroMovementSpeed,hero.location.y, hero.HeroSize))
      {
        hero.location.x = hero.location.x + hero.HeroMovementSpeed;
      }
      else
      {
        SetBonkAction();
      }      
    }
  }
}

void keyPressed()
{
  if (key == 'r' /*&& GameIsRunning==false*/) 
  {
     ResetGame();
  } 
}


// the maze has no specific class so I am checking the maze collision in the main project
boolean DidYouHitTheMaze(float x, float y, float size)
{ 
  // if you have all the keys, and the door is open, and you are moving off the screen, you are allowed to move into the door area without bonking, but once you are at y<0, you win
  if (hero.TotalNumberOfKeys == 3)
  {
    if (x+size>=180 && x<=220)
    {
      if (y<=20 && y>0)
      {
        return false;
      }
      else if (y<0)
      {
        YouWin();
        return false;
      }
    }
  }
    
  for (int loop=0;loop<Maze.size();loop++)
  {
    // since the source point of the objects is the top left corner then you only need to check the location.x position plus the size of the character, but on the right-hand side you only need to check x since its at the left most position
    if ( (x+size>=Maze.get(loop).x1 && x<=Maze.get(loop).x2) )
     // since the source point of the objects is the top left corner then you only need to check the location.y position plus the size of the character to see if the character is collecting downwards into an object, and the right-hand side you only need to check y since its at the top most position
     if ( (y+size>=Maze.get(loop).y1 && y<=Maze.get(loop).y2)) 
     {
        return true;
     }
  }  
  return false;
}

void GameOver() 
{
  // Display Game Over  
  textSize(60);
  fill(255,0,0);
  text("Game Over",65,190);
  println("Press 'r' to restart");
  GameIsRunning=false;  
}

void YouWin() 
{
  // Display You WIN!  
  textSize(60);
  fill(0,255,0);
  text("You WIN!",90,190);
  println("Press 'r' to restart");
  GameIsRunning=false;  
}
