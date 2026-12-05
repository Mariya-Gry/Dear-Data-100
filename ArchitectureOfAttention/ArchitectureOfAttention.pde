Table advertisements;
Advertisement[] ads;
Advertisement selectedAd = null;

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
  
  displayInformation();
}
//Select an advertisement when the mouse is clicked 
void mousePressed()
{
  //Close the information panel if it is open 
  if (selectedAd != null)
  {
    selectedAd = null;
    return;
  }
  
  for (int i = 0; i < ads.length; i++)
  {
    int column = i % 15;
    int row = i / 15;
    
    float x = 75 + column * 75;
    float y = 130 + row * 80;
    
    if (ads[i].isHovered(x, y))
    {
      selectedAd = ads[i];
      
      println("Selected advertisement: " + selectedAd.id);
      println("Category: " + selectedAd.category);
      println("Attention: " + selectedAd.attention);
      println("Response: " + selectedAd.response);
      
      break;
    }
  }
}
//Display information about the selected advertisement
void displayInformation()
{
  if (selectedAd ==null)
  {
    return;
  }
  
  //Dark transparent overlay
  noStroke();
  fill(0, 180);
  rect(0, 0, width, height);
  
  //Information panel
  fill(14, 21, 38);
  stroke(70, 180, 220);
  strokeWeight(1);
  rect(250, 70, 700, 660, 15);
  
  //Panel title
  fill(100, 220, 240);
  textAlign(LEFT, TOP);
  textSize(14);
  text("ARCHITECTURE OF ATTENTION", 280, 95);
  
  //Advertisement ID
  fill(255);
  textSize(26);
  text("ADVERTISEMENT / " + selectedAd.id, 280, 130);
  
  //Basic advertisement information
  textSize(16);
  text("Category: " + selectedAd.category, 280, 190);
  text("Attention: " + selectedAd.attention + "/5", 280, 230);
  text("Response: " + selectedAd.response, 280, 270);
}
