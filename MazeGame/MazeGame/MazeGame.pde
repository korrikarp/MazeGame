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
  Monsters.add(new Monster(360,40));
  Monsters.add(new Monster(120,120));
  Monsters.add(new Monster(280,120));
  
  ResetGame();
}

void draw() 
{
  background(170);
  noStroke();
 
  if (GameIsRunning)
  {
    DrawMaze();
    hero.Draw();
    MoveHero();
    DrawKeys();
    DrawMonsters();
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
  hero.SetPosition(360,360);  
  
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
  }

  
}
void DrawMaze()
{
  fill(120);
  // loop through all the maze elements and draw their rect
  for (int loop=0;loop<Maze.size();loop++)
  {
       rect(Maze.get(loop).x1,Maze.get(loop).y1,Maze.get(loop).x2,Maze.get(loop).y2);
  }  
  // now draw gate with the 3 coloured locks
  fill(200);
  rect(180,0,220,20);
  fill(255,0,0);
  rect(187,10,193,16);
  fill(0,255,0);
  rect(196,10,203,16);
  fill(0,0,255);
  rect(206,10,212,16);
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
        println("Bonk");          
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
          println("Bonk");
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
          println("Bonk");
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
          println("Bonk");
      }     
      
    }    
  }
}

boolean DidYouHitTheMaze(float x, float y, float size)
{ 
  
  for (int loop=0;loop<Maze.size();loop++)
  {
     if ( (x+size>=Maze.get(loop).x1 && x+size<=Maze.get(loop).x2) || (x-size>=Maze.get(loop).x1 && x-size<=Maze.get(loop).x2) )
     {
       if ( (y+size>=Maze.get(loop).y1 && y+size<=Maze.get(loop).y2) || (y-size>=Maze.get(loop).y1 && y-size<=Maze.get(loop).y2) ) 
       {
         return true;
       }
     }
  }  
  return false;
}
