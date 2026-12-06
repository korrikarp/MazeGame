// Global Variables

boolean GameIsRunning = true;


// Making an array of tile objects that are the screen dimensions broken into squaresize chunks
ArrayList<MazeBlock> Maze = new ArrayList<MazeBlock>();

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
  }
  

}
void ResetGame()
{
  // set Hero start positions;
  hero.SetPosition(360,360);
  
  // set Monster start positions;
  
}
void DrawMaze()
{
  fill(120);
  // loop through all the maze elements and draw their rect
  for (int loop=0;loop<Maze.size();loop++)
  {
       rect(Maze.get(loop).x1,Maze.get(loop).y1,Maze.get(loop).x2,Maze.get(loop).y2);
  }  
  // now draw gate with the 3 locks
  fill(200);
  rect(180,0,220,20);
  fill(255,0,0);
  rect(187,10,193,16);
  fill(0,255,0);
  rect(196,10,203,16);
  fill(0,0,255);
  rect(206,10,212,16);
}
