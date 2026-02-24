int isl = 256;
//int nol = (int)(log(isl)/log(10));
int nol = 1;
int level = 1;
int aox, aoy, box, boy, cox, coy;
int col = #F00000;
int up = 600;
void setup()
{
  aox = 960;
  aoy = 100;
  box = 452;
  boy = 980;
  cox = 1468;
  coy = 980;
  fullScreen();
  background(0);
  noFill();
  stroke(255);
  strokeWeight(1);
  triangle(aox, aoy, box, boy, cox, coy);
  
}
void draw()
{
  col = #000000;
  if(mousePressed)
  trio(aox, aoy, box, boy, cox, coy);
}
void mousePressed()
{
  if(mouseButton == LEFT)
  nol++;
  if(mouseButton == RIGHT && nol>1)
  {
    background(0);
    nol--;
  }
}

void trio(int ax, int ay, int bx, int by, int cx, int cy)
{
  if(level == nol)
  return;
  
  int lx = (ax+bx)/2;
  int ly = (ay+by)/2;
  int rx = (ax+cx)/2;
  int ry = (ay+cy)/2;
  stroke(col);
  col = col+up;
  line(ax, ay, lx, ly);
  stroke(col);
  col = col+up;
  line(lx, ly, rx, ry);
  stroke(col);
  col = col+up;
  line(rx, ry, ax, ay);
  level++;
  trio(ax, ay, lx, ly, rx, ry);
  level--;
  
  rx = (bx+cx)/2;
  ry = (by+cy)/2;
  stroke(col);
  col = col+up;
  line(bx, by, lx, ly);
  stroke(col);
  col = col+up;
  line(lx, ly, rx, ry);
  stroke(col);
  col = col+up;
  line(rx, ry, bx, by);
  level++;
  trio(bx, by, lx, ly, rx, ry);
  level--;
  
  lx = (ax+cx)/2;
  ly = (ay+cy)/2;
  stroke(col);
  col = col+up;
  line(cx, cy, lx, ly);
  stroke(col);
  col = col+up;
  line(lx, ly, rx, ry);
  stroke(col);
  col = col+up;
  line(rx, ry, cx, cy);
  level++;
  trio(cx, cy, lx, ly, rx, ry);
  level--;
}
