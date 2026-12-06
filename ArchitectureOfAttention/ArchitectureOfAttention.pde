Table advertisements;
Advertisement[] ads;
Advertisement selectedAd = null;
//Controls the visibility of the visual guide
boolean showLegend = false;

//Controls the current visualisation mode
int currentView = 1;

//Interface fonts
PFont titleFont;
PFont bodyFont;

//Responsive interface
float interfaceScale;
float offsetX;
float offsetY;

void setup()
{
  fullScreen();
  
  interfaceScale = min(width / 1200.0, height / 800.0);
  
  offsetX = (width - 1200 * interfaceScale) / 2;
  offsetY = (height - 800 * interfaceScale) / 2;
  
  titleFont = createFont("Orbitron-VariableFont_wght.ttf", 28);
  bodyFont = createFont("Rajdhani-Medium.ttf", 18);
  
  textFont(bodyFont);
  
  advertisements = loadTable("advertisements.csv", "header");
  
  ads = new Advertisement[advertisements.getRowCount()];
  
  for (int i = 0; i < ads.length; i++)
  {
    ads[i] = new Advertisement(advertisements.getRow(i));
  }
  
  println("Total objects: " + ads.length);
  
  println("First ID: " + ads[0].id);
  println("Last ID: " + ads[ads.length - 1].id);
}

void draw()
{
  background(8, 11, 24);
  
  pushMatrix();
  
  translate(offsetX, offsetY);
  scale(interfaceScale);
  
  if (currentView == 2)
  {
    displayCity();
    displayLegend();
    popMatrix();
    return;
  }
  
  for (int i = 0; i < ads.length; i++)
  {
    int column = i % 15;
    int row = i / 15;
    
    float x = 75 + column * 75;
    float y = 160 + row * 80;
    
    ads[i].displayPlanet(x, y);
  }
  
  displayHeader();
  
  displayInformation();
  
  displayLegend();
  
  popMatrix();
}
//Select an advertisement when the mouse is clicked 
void mousePressed()
{
  if (currentView != 1)
  {
    return;
  }
  
  if (showLegend)
  {
    return;
  }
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
    float y = 160 + row * 80;
    
    if (ads[i].isHovered(x,y))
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
//Display detailed information about the selected advertisement
void displayInformation()
{
  if (selectedAd ==null)
  {
    return;
  }
  //Dark overlay
  noStroke();
  fill(0, 200);
  rect(0, 0, 1200, 800);
  
  //Category colour
  color accent = selectedAd.getCategoryColour();
  
  //Main Information panel
  fill(14, 21, 38);
  stroke(accent, 180);
  strokeWeight(1);
  rect(160, 25, 880, 700, 15);
  
  textAlign(LEFT, TOP);
  
  //Header
  textFont(titleFont);
  
  
  fill(accent);
  textSize(17);
  text("ARCHITECTURE OF ATTENTION", 190, 65);
  
  fill(255);
  textSize(26);
  text("OBSERVATION / " + selectedAd.id, 190, 95);
  textFont(bodyFont);
  
  //Planet preview
  selectedAd.displayPlanet(950, 110);
  
  //Observation details
  textFont(titleFont);
  fill(accent);
  textSize(15);
  text("01 / OBSERVATION DETAILS", 190, 160);
  
  textFont(bodyFont);
  fill(220, 230, 245);
  textSize(19);
  
  text("Date: " + selectedAd.date, 190, 195);
  text("Time: " + selectedAd.time, 190, 225);
  text("Medium: " + selectedAd.medium, 190, 255, 390, 45);
  text("Medium group: " + selectedAd.mediumGroup, 190, 305);
  text("Capture method: " + selectedAd.captureMethod, 190, 335);
  text("Encounters: " + selectedAd.encounters, 190, 365);
  
  //Advertising design
  fill(accent);
  textSize(17);
  text("02 / ADVERTISING DESIGN", 620, 160);
  
  fill(220, 230, 245);
  textSize(17);
  
  text("Category: " + selectedAd.category, 620, 195, 390, 45);
  text("Category group: " + selectedAd.categoryGroup, 620, 245);
  text("Size: " + selectedAd.size, 620, 275);
  text("Colour: " + selectedAd.colour, 620, 305, 390, 65);
  
  //Detailed descriptions
  fill(accent);
  text("ADVERTISING TECHNIQUE", 190, 405);
  
  fill(220, 230, 245);
  text(selectedAd.technique, 190, 430, 390, 110);
  
  fill(accent);
  text("VISUAL DESCRIPTION", 620, 405);
  
  fill(220, 230, 245);
  text(selectedAd.visual, 620, 430, 390, 110);
  
  //Personal impact
  fill(accent);
  textSize(17);
  text("03 / PERSONAL IMPACT", 190, 555);
  
  fill(220, 230, 245);
  textSize(17);
  
  text("Relevance: " + selectedAd.relevance, 190, 590);
  text("Response: " + selectedAd.response, 190, 620, 390, 60);
  text("Response group: " + selectedAd.responseGroup, 620, 590);
  text("Attention: " + selectedAd.attention + "/5", 620, 620);
  
  //Attention level indicator
  noStroke();
  
  for (int i = 0; i < 5; i++)
  {
    if (i < selectedAd.attention)
    {
      fill(accent);
    }
    else
    {
      fill(40, 50, 70);
    }
    
    rect(620 + i * 55, 650, 45, 8, 3);
  }
  
  //Closing instruction
  fill(150, 165, 190);
  textSize(14);
  textAlign(CENTER, TOP);
  text("CLICK TO RETURN TO THE UNIVERSE", 600, 690);
  
  textAlign(LEFT, TOP);
}
//Display the main interface
void displayHeader()
{
  textAlign(LEFT, TOP);
  
  textFont(bodyFont);
  textSize(12);
  fill(130, 155, 185);
  text("DEAR DATA 100 / PERSONAL OBSERVATION PROJECT", 40, 15);
  
  textFont(titleFont);
  textSize(28);
  fill(235, 240, 255);
  text("ARCHITECTURE OF ATTENTION", 40, 32);
  
  textFont(bodyFont);
  textSize(17);
  fill(160, 180, 205);
  text("A personal universe of advertising encounters", 40, 65);
  
  //Interface divider
  stroke(45, 60, 85);
  strokeWeight(1);
  line(40, 90, 1160, 90);
  
  //Number of observations 
  textSize(13);
  fill(100, 210, 230);
  text(ads.length + " OBSERVATIONS", 40, 97);
  
  //Interaction insctruction
  textAlign(RIGHT, TOP);
  fill(160, 180, 205);
  text("CLICK A PLANET TO EXPLORE", 1160, 97);
  
  textAlign(LEFT, TOP);
  
  //Visual guide instruction
  stroke(45, 60, 85);
  strokeWeight(1);
  line(40, 735, 1160, 735);
  
  textFont(bodyFont);
  textSize(15);
  fill(100, 210, 230);
  textAlign(CENTER, TOP);
  text("[ L ] VISUAL DECODING GUIDE", 600, 750);
  
  textAlign(LEFT, TOP);
}
//Keyboard navigation
void keyReleased()
{
  if (key =='l' || key == 'L')
  {
    showLegend = !showLegend;
    selectedAd = null;
  }
  else if (key == '1')
  {
    currentView = 1;
    showLegend = false;
    selectedAd = null;
  }
  else if (key == '2')
  {
    currentView = 2;
    showLegend = false;
    selectedAd = null;
  }
  else if (key == '3')
  {
    currentView = 3;
    showLegend = false;
    selectedAd = null;
  }
}
//Display the visual decoding guide
void displayLegend()
{
  if (showLegend == false)
  {
    return;
  }
  
  //Dark background
  noStroke();
  fill(8, 11, 24);
  rect(0, 0, 1200, 800);
  
  textAlign(LEFT, TOP);
  
  textFont(bodyFont);
  textSize(14);
  fill(100, 210, 230);
  text("ARCHITECTURE OF ATTENTION / USER GUIDE", 40, 25);
  
  textFont(titleFont);
  textSize(30);
  fill(235, 240, 255);
  text("VISUAL DECODING GUIDE", 40, 50);
  
  textFont(bodyFont);
  textSize(18);
  fill(160, 180, 205);
  text("Every planet represents one advertising observation.", 40, 95);
  
  stroke(45, 60, 85);
  strokeWeight(1);
  line(40, 130, 1160, 130);
  
  //01 - Category colour
  textFont(titleFont);
  textSize(16);
  fill(100, 210, 230);
  text("01 / CATEGORY", 40, 150);
  
  textFont(bodyFont);
  textSize(16);
  fill(160, 180, 205);
  text("Colour represents the advertising category.", 40, 180);
  
  displayCategoryKey(50, 215, color(255, 100, 132), "Food & drink");
  displayCategoryKey(50, 245, color(168, 121, 255), "Entertainment & culture");
  displayCategoryKey(50, 275, color(54, 214, 231), "Home & property");
  displayCategoryKey(50, 305, color(255, 180, 94), "Fashion");
  displayCategoryKey(50, 335, color(95, 136, 255), "Technology");
  displayCategoryKey(50, 365, color(104, 214, 160), "Community & public");
  displayCategoryKey(50, 395, color(248, 221, 112), "Education & career");
  
  displayCategoryKey(300, 215, color(231, 133, 213), "Beauty");
  displayCategoryKey(300, 245, color(255, 121, 87), "Health & fitness");
  displayCategoryKey(300, 275, color(179, 222, 104), "Retail");
  displayCategoryKey(300, 305, color(99, 183, 186), "Finance");
  displayCategoryKey(300, 335, color(210, 82, 130), "Gambling");
  displayCategoryKey(300, 365, color(165, 182, 255), "Travel");
  displayCategoryKey(300, 395, color(180, 183, 197), "Other");
  
  //02 - Attention level
  textFont(titleFont);
  textSize(16);
  fill(100, 210, 230);
  text("02 / ATTENTION", 620, 150);
  
  textFont(bodyFont);
  textSize(16);
  fill(160, 180, 205);
  text("Planet diameter represents attention level.", 620, 180);
  
  for (int i = 1; i <= 5; i++)
  {
    float diameter = map(i, 1, 5, 20, 50);
    float x = 660 + (i - 1) * 105;
    
    noStroke();
    fill(168, 121, 255, 40);
    circle(x, 245, diameter + 12);
    
    fill(168, 121, 255);
    circle(x, 245, diameter);
    
    fill(255, 100);
    circle(x - diameter / 5, 245 - diameter / 5, diameter / 5);
    
    fill(220, 230, 245);
    textAlign(CENTER, TOP);
    text(i, x, 285);
  }
textAlign(LEFT, TOP);  

//03 - Personal relevance
textFont(titleFont);
textSize(16);
fill(100, 210, 230);
text("03 / RELEVANCE", 620, 320);

textFont(bodyFont);
textSize(16);
fill(160, 180, 205);
text("Glow intensity represents personal relevance.", 620, 350);

String[] relevanceLabels = {"Low", "Medium", "High"};
int[] glowLevels = {4, 10, 20};

for (int i = 0; i < 3; i++)
{
  float x = 690 + i * 170;
  
  noStroke();
  
  //Draw the glow
  for (int j = 12; j > 0; j--)
  {
    fill(104, 214, 160, glowLevels[i]);
    circle(x, 415, 30 + j * 2);
  }
  
  //Draw the planet
  fill(104, 214, 160);
  circle(x, 415, 30);
  
  //Draw the label
  fill(220, 230, 245);
  textAlign(CENTER, TOP);
  text(relevanceLabels[i], x, 450);
}

textAlign(LEFT, TOP);

//04 - Advertisement medium
textFont(titleFont);
textSize(16);
fill(100, 210, 230);
text("04 / MEDIUM", 40, 475);

textFont(bodyFont);
textSize(16);
fill(160, 180, 205);
text("Orbital inclination represents the advertising medium.", 40, 500);

String[] mediumLabels = {
  "Social media", "Transport", "Outdoor", "Email", "Campus", "Web & apps"
};

int[] orbitAngles = {-60, -30, 0, 30, 60, 90};

for (int i = 0; i < 6; i++)
{
  float x = 80 + i * 90;
  float y = 555;
  
  //Planet
  noStroke();
  fill(54, 214, 231, 100);
  circle(x, y, 28);
  
  //Orbital ring
  pushMatrix();
  
  translate(x, y);
  rotate(radians(orbitAngles[i]));
  
  noFill();
  stroke(54, 214, 231);
  strokeWeight(1.5);
  ellipse(0, 0, 44, 14);
  
  popMatrix();
  
  //Medium Label
  fill(220, 230, 245);
  textSize(14);
  textAlign(CENTER, TOP);
  text(mediumLabels[i], x, 590);
}

textAlign(LEFT, TOP);

//05 - Advertisement encounters
textFont(titleFont);
textSize(16);
fill(100, 210, 230);
text("05 / ENCOUNTERS", 620, 475);

textFont(bodyFont);
textSize(16);
fill(160, 180, 205);
text("Satellites represent the number of encounters.", 620, 500);

int[] encounterLevels = {1, 2, 3, 10};

for (int i = 0; i < 4; i++)
{
  float x = 670 + i * 140;
  float y = 555;
  
  noStroke();
  
  //Planet
  fill(255, 180, 94, 40);
  circle(x, y, 42);
  
  fill(255, 180, 94);
  circle(x, y, 28);
  
  //Satellites
  for (int j = 0; j < encounterLevels[i]; j++)
  {
    float angle = TWO_PI * j / encounterLevels[i];
    
    float sx = x + cos(angle) * 24;
    float sy = y + sin(angle) * 24;
    
    fill(255, 180, 94, 40);
    circle(sx, sy, 10);
    
    fill(255, 180, 94);
    circle(sx, sy, 5);
    
    fill(255, 220);
    circle(sx, sy, 2);
  }
  
  //Encounter label
  fill(220, 230, 245);
  textSize(16);
  textAlign(CENTER, TOP);
  text(encounterLevels[i], x, 590);
}

textAlign(LEFT, TOP);

//06 - Emotional response
textFont(titleFont);
textSize(16);
fill(100, 210, 230);
text("06 / EMOTIONAL RESPONSE", 40, 625);

textFont(bodyFont);
textSize(16);
fill(160, 180, 205);
text("Energy patterns represent emotional reactions.", 40, 650);

String[] responseLabels = {
  "Positive", "Negative", "Curious", "Desire", "Mixed", "Neutral"
};

String[] responseTypes = {
  "positive", "negative", "curious", "desire", "mixed", "neutral"
};

for (int i = 0; i < responseLabels.length; i++)
{
  float x = 130 + i * 188;
  float y = 700;
  
  //Planet
  noStroke();
  
  fill(168, 121, 255, 40);
  circle(x, y, 42);
  
  fill(168, 121, 255);
  circle(x, y, 28);
  
  //Find an advertisement with this response
  for (int j = 0; j < ads.length; j++)
  {
    if(ads[j].responseGroup.equals(responseTypes[i]))
    {
      ads[j].displayResponse(x, y, 28);
      break;
    }
  }
  
  //Response Label
  fill(220, 230, 245);
  textSize(15);
  textAlign(CENTER, TOP);
  text(responseLabels[i], x, 730);
}

textAlign(LEFT, TOP);
  
  //Closing instruction
  textAlign(CENTER, TOP);
  fill(150, 165, 190);
  textSize(15);
  text("PRESS L TO RETURN TO THE UNIVERSE", 600, 760);
  
  textAlign(LEFT, TOP);
}
//Display a category colour and its label
void displayCategoryKey(float x, float y, color c, String label)
{
  noStroke();
  
  fill(c, 35);
  circle(x, y + 10, 24);
  
  fill(c);
  circle(x, y + 10, 12);
  
  textFont(bodyFont);
  textSize(17);
  fill(220, 230, 245);
  
  textAlign(LEFT, TOP);
  text(label, x + 22, y);
}

//Display the cyber city
void displayCity()
{
  textAlign(CENTER, CENTER);
  textFont(titleFont);
  textSize(32);
  fill(100, 210, 230);
  
  text("CYBER CITY", 600, 350);
  
  textFont(bodyFont);
  textSize(18);
  fill(160, 180, 205);
  
  text("A digital city of advertising encounters", 600, 400);
  
  textAlign(LEFT, TOP);
}
