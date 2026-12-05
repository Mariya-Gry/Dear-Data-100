Table advertisements;
Advertisement[] ads;

void setup()
{
  size(1200, 800);
  
  advertisements = loadTable("advertisements.csv", "header");
  
  ads = new Advertisement[advertisements.getRowCount()];
  
  for (int i = 0; i < ads.length; i++)
  {
    ads[i] = new Advertisement(advertisements.getRow(i));
  }
  
  println("Total objects: " + ads.length);
  
  println("First ID: " + ads[0].id);
  println("Last ID: " + ads[104].id);
}

void draw()
{
  background(8, 11, 24);
  
  for (int i = 0; i < ads.length; i++)
  {
    int column = i % 15;
    int row = i / 15;
    
    float x = 75 + column * 75;
    float y = 130 + row * 80;
    
    ads[i].displayPlanet(x, y);
  }
}
