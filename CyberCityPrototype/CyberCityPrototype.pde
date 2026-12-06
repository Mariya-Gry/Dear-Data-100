float cityGrowth = 0;
float roadMovement = 0;
float[] starX = new float[900];
float[] starY = new float[900];
float[] starSize = new float[900];
float[] starBrightness = new float[900];
float planetRotation = 0;
PGraphics cosmicSky;
PImage planetTexture;
PShape giantPlanet;

//Interactive building selection
Advertisement hoveredAd = null;

float closestDepth = Float.MAX_VALUE;

//Interactive camera position
float cameraX = 0;
float cameraY = -160;
float cameraZ = 650;

float cameraSpeed = 20;

//Camera viewing angles
float cameraYaw = 0;
float cameraPitch = atan2(60, 2150);

float rotationSpeed = 0.025;

//Advertisement data
Table advertisementData;
Advertisement[] advertisements;
Advertisement selectedAd = null;

//Interface controls
boolean showLegend = false;

//Interface coordinates
float interfaceScale = 1;
float offsetX = 0;
float offsetY = 0;
void setup()
{ 
 size(1600, 850, P3D);
smooth(4);

surface.setResizable(true);
surface.setLocation(10, 20);
  
  // Load advertising observations
advertisementData = loadTable("advertisements.csv", "header");

println("Total observations: " + advertisementData.getRowCount());

loadAdvertisements();

//Test the first advertisement object
println("First advertisement ID: " + advertisements[0].id);
println("Category: " + advertisements[0].category);
println("Attention: " + advertisements[0].attention);
println("Relevance: " + advertisements[0].relevance);
  
  
  createCosmicSky();
  createPlanetTexture();
  
  sphereDetail(40);
  
  giantPlanet = createShape(SPHERE, 1450);
  giantPlanet.setStroke(false);
  giantPlanet.setTexture(planetTexture);
}

void draw()
{
  background(5, 7, 20);

  //Display the cosmic background
  hint(DISABLE_DEPTH_TEST);

  setScreenProjection();

  pushStyle();
  imageMode(CORNER);
  noTint();

  image(cosmicSky, 0, 0, width, height);

  popStyle();

  hint(ENABLE_DEPTH_TEST);

  //3D perspective
  perspective(
    PI / 3.0,
    float(width) / height,
    1, 15000
  );

  //Interactive camera position
  updateCamera();

  //Calculate the viewing direction
  float lookX = sin(cameraYaw) * cos(cameraPitch);
  float lookY = sin(cameraPitch);
  float lookZ = -cos(cameraYaw) * cos(cameraPitch);

  //Position and direction of the camera
  camera(
    cameraX,
    cameraY,
    cameraZ,
    cameraX + lookX * 2150,
    cameraY + lookY * 2150,
    cameraZ + lookZ * 2150,
    0, 1, 0
  );

  //Display the 3D environment
  displayGiantPlanet();
  displayGround();

  cityGrowth = min(cityGrowth + 0.008, 1);

  displayCity();
  displayLightTrails();

  //Display the 2D interface
  hint(DISABLE_DEPTH_TEST);

  setScreenProjection();

 displayCityInterface();
  
  if (selectedAd != null)
  {
    displayCityInformation();
  }

  hint(ENABLE_DEPTH_TEST);
}

//Digital ground grid
void displayGround()
{
  //Solid dark ground surface 
  noStroke();
  fill(5, 9, 23);
  
  beginShape(QUADS);
  vertex(-20000, 1, 2000);
  vertex(20000, 1, 2000);
  vertex(20000, 1, -12000);
  vertex(-20000, 1, -12000);
  endShape();
  
  stroke(35, 130, 210, 150);
  strokeWeight(1);
  
  //Longitudinal grid lines
  for (int x = -2000; x <= 2000; x += 100)
  {
    line(x, 0, 1000, x, 0, -6000);
  }
  
  //Horizontal grid lines
  for (int z = -6000; z <= 1000; z += 100)
  {
    line(-2000, 0, z, 2000, 0, z);
  }
  
  //Neon road glow
for (int glow = 8; glow > 0; glow--)
{
  stroke(0, 180, 255, 12);
  strokeWeight(glow * 4);

  line(-180, -1, 1000, -180, -1, -6000);
  line(180, -1, 1000, 180, -1, -6000);
}

//Bright road boundaries
stroke(80, 230, 255);
strokeWeight(3);

line(-180, -2, 1000, -180, -2, -6000);
line(180, -2, 1000, 180, -2, -6000);

//Orange and pink energy lanes
for (int glow = 6; glow > 0; glow--)
{
  strokeWeight(glow * 3);

  stroke(255, 100, 20, 15);
  line(-65, -1, 1000, -65, -1, -6000);

  stroke(255, 30, 180, 15);
  line(65, -1, 1000, 65, -1, -6000);
}

//Bright energy cores
strokeWeight(2);

stroke(255, 150, 60, 180);
line(-65, -2, 1000, -65, -2, -6000);

stroke(255, 60, 200, 180);
line(65, -2, 1000, 65, -2, -6000);
}

//Display the city using real advertisement data
void displayCity()
{
  
  hoveredAd = null;
closestDepth = Float.MAX_VALUE;

  int[] districtCounts = new int[6];

  for (int i = 0; i < advertisements.length; i++)
  {
    Advertisement ad = advertisements[i];

    int district = ad.getDistrict();

    if (district < 0)
    {
      continue;
    }

    int position = districtCounts[district];

    float distance = 310 + (district % 3) * 230;

    float x;

    if (district < 3)
    {
      x = -distance;
    }
    else
    {
      x = distance;
    }

    float z = 100 - position * 220;

    float h = ad.getBuildingHeight();
    float w = ad.getBuildingWidth();

    color neon = ad.getCategoryColour();
    
    //Calculate the current animated building height
float growth = constrain(
  cityGrowth * 2 - position * 0.035, 0, 1
);

if (growth > 0 && !showLegend)
{
  checkBuildingHover(ad, x, z, w, h * growth);
}

    displayBuilding(x, z, w, h, neon, position, ad.encounters, ad.responseGroup);
    
    //Highlight the selected or hovered advertisement
if (growth > 0)
{
  if (ad == selectedAd)
  {
    highlightBuilding(x, z, w, h * growth,
                      color(255, 220, 100));
  }
  else if (ad == hoveredAd)
  {
    highlightBuilding(x, z, w, h * growth,
                      color(255));
  }
}

    districtCounts[district]++;
  }
}

//Draw an animated 3D skycraper
void displayBuilding(float x, float z, float w, float h, color neon, int index, int encounters, String responseGroup)
{
  float growth = constrain(
  cityGrowth * 2 - index * 0.035, 0, 1 );
  
  float currentHeight = h * growth;
  
  if (currentHeight <= 0)
  {
    return;
  }
  
  displayReflection(x, z, w, h, neon, growth);
  
  pushMatrix();
  
  translate(x, -currentHeight / 2, z);
  
  //Dark building structure
  fill(8, 15, 32);
  
  //Animated neon intensity
  float pulse = map(sin(frameCount * 0.035 + index * 0.4), -1, 1, 0.65, 1);
  
  //Outer neon glow
  noFill();
  
  for (int i = 4; i > 0; i--)
  {
    stroke(neon, 12 * pulse * growth);
    strokeWeight(i * 2);
    
    box(w, currentHeight, w);
  }
  
  //Main building structure
  fill(8, 15, 32);
  stroke(neon, 255 * pulse * growth);
  strokeWeight(1.5);
  
  box(w, currentHeight, w);
  
  //Vertical neon architecture
  for (int glow = 5; glow > 0; glow--)
  {
    stroke(neon, 18 * pulse * growth);
    strokeWeight(glow * 3);
    
    line(-w/2, -currentHeight/2, w/2 + 2, -w/2, currentHeight/2, w/2 + 2);
    
    line(w/2, -currentHeight/2, w/2 + 2, w/2, currentHeight/2, w/2 + 2);
  }
  
  //Bright neon edges
  stroke(neon, 255 * pulse * growth);
  strokeWeight(3);
  
  line(-w/2, -currentHeight/2, w/2 + 2, -w/2, currentHeight/2, w/2 + 2);
    
    line(w/2, -currentHeight/2, w/2 + 2, w/2, currentHeight/2, w/2 + 2);
    
    //Illuminated rooftop
    stroke(neon, 255);
    strokeWeight(3);
    
    line(-w/2, -currentHeight/2, w/2, w/2, -currentHeight/2, w/2);
    
    //Display emotional response above the building
displayBuildingResponse(w, currentHeight, responseGroup, growth);
  
  //Special rooftop windows represent repeated encounters
noStroke();

for (int i = 0; i < encounters; i++)
{
  float lightX = -w/2 + (i + 0.5) * w/encounters;
  float lightY = -currentHeight/2 + 8;

  pushMatrix();

  translate(lightX, lightY, w/2 + 4);

  //Outer glow
  fill(180, 230, 255, 70 * growth);
  circle(0, 0, 12);

  //Bright encounter light
  fill(255, 255 * growth);
  circle(0, 0, 5);

  popMatrix();
}
  
 //Detailed illuminated windows
float windowWidth = 8;
float windowHeight = 12;

noStroke();

for (float y = -currentHeight / 2 + 15;
     y < currentHeight / 2 - 15;
     y += 22)
{
  for (float wx = -w / 2 + 12;
       wx < w / 2 - 12;
       wx += 15)
  {
    float windowLight = map(
      sin(frameCount * 0.025 + wx * 0.1 + y * 0.05 + index),
      -1, 1, 70, 255
    );

    //Front facade
    pushMatrix();

    translate(wx, y, w / 2 + 2);

    //Window glow
    fill(neon, 25 * growth);
    rect(-3, -3, windowWidth + 6, windowHeight + 6);

    //Bright window
    fill(neon, windowLight * growth);
    rect(0, 0, windowWidth, windowHeight);

    popMatrix();

    //Side facade
    pushMatrix();

    translate(
      x < 0 ? w / 2 + 2 : -w / 2 - 2,
      y, wx
    );

    rotateY(HALF_PI);

    fill(neon, 25 * growth);
    rect(-3, -3, windowWidth + 6, windowHeight + 6);

    fill(neon, windowLight * growth);
    rect(0, 0, windowWidth, windowHeight);

    popMatrix();
  }
}
  
  popMatrix();
}
//Animated neon traffic trails 
void displayLightTrails()
{
  roadMovement = (roadMovement + 18) % 6000;
  
  for (int i = 0; i < 12; i++)
  {
    float z = 500 - ((roadMovement + i * 500) % 6000);
    
    //Orange light trails
    for (int glow = 5; glow > 0; glow--)
    {
      stroke(255, 100, 20, 20);
      strokeWeight(glow * 3);
      
      line(-65, -2, z, -65, -2, z - 380);
    }
    
    //Bright orange core
    stroke(255, 220, 150);
    strokeWeight(3);
    
    line(-65, -2, z, -65, -2, z - 380);
    
    //Opposite direction
    float otherZ = -5500 + ((roadMovement + i * 500) % 6000);
    
    //pink light trails
    for (int glow = 5; glow > 0; glow--)
    {
      stroke(255, 30, 180, 20);
      strokeWeight(glow * 3);
      
      line(65, -2, otherZ, 65, -2, otherZ + 380);
    }
    
    //Bright pink core
    stroke(255, 180, 240);
    strokeWeight(3);
    
    line(65, -2, otherZ, 65, -2, otherZ + 380);
  }
}

//Generate a procedural cosmic background
void createCosmicSky()
{
  cosmicSky = createGraphics(1600, 900);

  cosmicSky.beginDraw();
  cosmicSky.background(3, 5, 18);
  cosmicSky.noStroke();

  randomSeed(125);

  //Nebula clouds
  for (int i = 0; i < 3500; i++)
  {
    float x = random(cosmicSky.width);

    float y = cosmicSky.height * 0.3
      + sin(x * 0.004) * 130
      + randomGaussian() * 95;

    float cloudSize = random(30, 180);

    if (i % 3 == 0)
    {
      cosmicSky.fill(120, 20, 220, 5);
    }
    else if (i % 3 == 1)
    {
      cosmicSky.fill(20, 80, 230, 5);
    }
    else
    {
      cosmicSky.fill(220, 30, 150, 4);
    }

    cosmicSky.circle(x, y, cloudSize);
  }

  //Distant stars
  for (int i = 0; i < 2200; i++)
  {
    float x = random(cosmicSky.width);
    float y = random(cosmicSky.height);
    float s = random(0.5, 2.5);

    cosmicSky.fill(180, 210, 255, random(50, 230));
    cosmicSky.circle(x, y, s);
  }

  //Bright stars with soft glow
  for (int i = 0; i < 100; i++)
  {
    float x = random(cosmicSky.width);
    float y = random(cosmicSky.height);

    for (int glow = 8; glow > 0; glow--)
    {
      cosmicSky.fill(90, 150, 255, 12);
      cosmicSky.circle(x, y, glow * 2);
    }

    cosmicSky.fill(230, 240, 255);
    cosmicSky.circle(x, y, 2.5);
  }

  cosmicSky.endDraw();
}

//Display a giant rotating planet
void displayGiantPlanet()
{
  pushMatrix();
  pushStyle();

  //Planet position in the sky
  translate(1800, -2100, -8500);

  float radius = 1450;

  //Atmospheric glow
  noStroke();

  for (int i = 20; i > 0; i--)
  {
    fill(255, 175, 100, 7);

    circle(0, 0, radius * 2 + i * 18);
  }

  //Planet lighting
  ambientLight(65, 30, 45);
  directionalLight(255, 210, 150, 1, 0.5, -1);
  directionalLight(220, 70, 130, -1, 0, -0.5);

  //Textured rotating planet
  pushMatrix();
  
  rotateZ(radians(-15));
  rotateY(planetRotation);
  
  shape(giantPlanet);
  
  popMatrix();

  noLights();

  //Planet rings
  pushMatrix();

  rotateZ(radians(-25));
  rotateX(radians(65));

  noFill();

  for (int i = 0; i < 45; i++)
  {
    float ringRadius = 1750 + i * 23;

    stroke(50 + i * 3, 210, 255, 100);
    strokeWeight(2);

    circle(0, 0, ringRadius * 2);
  }

  popMatrix();

  planetRotation += 0.003;

  popStyle();
  popMatrix();
}

//Generate a procedural gas giant texture
void createPlanetTexture()
{
  planetTexture = createImage(800, 400, RGB);
  
  planetTexture.loadPixels();
  
  noiseSeed(42);
  
  for (int y = 0; y < planetTexture.height; y++)
  {
    for (int x = 0; x < planetTexture.width; x++)
    {
      float nx = x * 0.008;
      float ny = y * 0.025;
      
      //Atmospheric turbulence
      float turbulence = noise(nx, ny) * 35;
      
      //Cloud bands
      float bands = sin(y * 0.055 + turbulence);
      
      float cloud = noise(nx * 2, ny * 2);
      
      float amount = map(bands, -1, 1, 0, 1);
      
      color darkBlue = color(8, 15, 65);
      color brightBlue = color(35, 150, 255);
      color purple = color(165, 55, 220);
      
      color surfaceColour = lerpColor(darkBlue, brightBlue, amount);
      
      surfaceColour = lerpColor(surfaceColour, purple, cloud * 0.65);
      
      planetTexture.pixels[
      x + y * planetTexture.width] = surfaceColour;
    }
  }
  
  planetTexture.updatePixels();
}
//Simulated neon reflections on the ground
void displayReflection(float x, float z,
                       float w, float h,
                       color neon, float growth)
{
  pushStyle();

  float reflectionLength = h * 0.65 * growth;

  for (int i = 0; i < 25; i++)
  {
    float progress = i / 25.0;

    float alpha = map(progress, 0, 1, 65, 0);

    float reflectionZ = z + w / 2
                        + progress * reflectionLength;

    stroke(neon, alpha * growth);
    strokeWeight(3);

    line(
      x - w / 2, -3, reflectionZ,
      x + w / 2, -3, reflectionZ
    );
  }

  popStyle();
}
//Create an object for each advertising observation
void loadAdvertisements()
{
  advertisements = new Advertisement[
    advertisementData.getRowCount()
  ];

  for (int i = 0; i < advertisements.length; i++)
  {
    TableRow row = advertisementData.getRow(i);

    advertisements[i] = new Advertisement(row);
  }

  println("Total advertisement objects: " 
    + advertisements.length);
}
//Rooftop energy patterns represent emotional responses
void displayBuildingResponse(float w, float h,
                             String responseGroup,
                             float growth)
{
  pushMatrix();
  pushStyle();

  translate(0, -h/2 - 12, w/2 + 3);

  noFill();
  stroke(230, 240, 255, 240 * growth);
  strokeWeight(2);

  if (responseGroup.equals("positive"))
  {
    //Vertical energy rays
    for (int i = 0; i < 5; i++)
    {
      float x = map(i, 0, 4, -w/3, w/3);
      float rayHeight = 25 - abs(i - 2) * 6;

      line(x, 0, x, -rayHeight);
    }
  }
  else if (responseGroup.equals("negative"))
  {
    //Irregular energy field
    beginShape();

    for (int i = 0; i < 9; i++)
    {
      float x = map(i, 0, 8, -w/3, w/3);
      float y = 0;

      if (i % 2 == 1)
      {
        y = -22;
      }

      vertex(x, y);
    }

    endShape();
  }
  else if (responseGroup.equals("curious"))
  {
    //Dashed energy line
    for (int i = 0; i < 5; i++)
    {
      float x = map(i, 0, 4, -w/3, w/3);

      line(x, -12, x + 6, -12);
    }
  }
  else if (responseGroup.equals("desire"))
  {
    //Double floating energy ring
    ellipse(0, -5, w * 0.65, 12);
    ellipse(0, -22, w * 0.45, 10);
  }
  else if (responseGroup.equals("mixed"))
  {
    //Half continuous, half dashed energy line
    line(-w/3, -12, 0, -12);

    for (int i = 0; i < 3; i++)
    {
      float x = i * w/9;

      line(x, -12, x + w/18, -12);
    }
  }

  //Neutral response has no additional pattern

  popStyle();
  popMatrix();
}
//Free camera movement and rotation
void updateCamera()
{
  if (keyPressed)
  {
    //Move forward
    if (key == 'w' || key == 'W')
    {
      cameraX += sin(cameraYaw) * cameraSpeed;
      cameraZ -= cos(cameraYaw) * cameraSpeed;
    }

    //Move backward
    else if (key == 's' || key == 'S')
    {
      cameraX -= sin(cameraYaw) * cameraSpeed;
      cameraZ += cos(cameraYaw) * cameraSpeed;
    }

    //Move left
    else if (key == 'a' || key == 'A')
    {
      cameraX -= cos(cameraYaw) * cameraSpeed;
      cameraZ -= sin(cameraYaw) * cameraSpeed;
    }

    //Move right
    else if (key == 'd' || key == 'D')
    {
      cameraX += cos(cameraYaw) * cameraSpeed;
      cameraZ += sin(cameraYaw) * cameraSpeed;
    }

    //Fly upward
    else if (key == 'q' || key == 'Q')
    {
      cameraY -= cameraSpeed;
    }

    //Fly downward
    else if (key == 'e' || key == 'E')
    {
      cameraY += cameraSpeed;
    }

    //Rotate the viewing direction
    if (key == CODED)
    {
      if (keyCode == LEFT)
      {
        cameraYaw -= rotationSpeed;
      }
      else if (keyCode == RIGHT)
      {
        cameraYaw += rotationSpeed;
      }
      else if (keyCode == UP)
      {
        cameraPitch -= rotationSpeed;
      }
      else if (keyCode == DOWN)
      {
        cameraPitch += rotationSpeed;
      }
    }

    //Reset camera position and rotation
    if (key == 'r' || key == 'R')
    {
      cameraX = 0;
      cameraY = -160;
      cameraZ = 650;

      cameraYaw = 0;
      cameraPitch = atan2(60, 2150);
    }
  }

  //Camera movement boundaries
  cameraX = constrain(cameraX, -1600, 1600);
  cameraY = constrain(cameraY, -1800, -80);
  cameraZ = constrain(cameraZ, -6200, 1800);

  //Prevent the camera from flipping upside down
  cameraPitch = constrain(
    cameraPitch, -PI/2 + 0.05, PI/2 - 0.05
  );
}
//Check whether the mouse is over a 3D building
void checkBuildingHover(Advertisement ad,
                        float x, float z,
                        float w, float h)
{
  float minX = Float.MAX_VALUE;
  float maxX = -Float.MAX_VALUE;

  float minY = Float.MAX_VALUE;
  float maxY = -Float.MAX_VALUE;

  //Project the eight corners of the building
  for (int i = 0; i < 2; i++)
  {
    for (int j = 0; j < 2; j++)
    {
      for (int k = 0; k < 2; k++)
      {
        float cornerX = x - w/2 + i*w;
        float cornerY = -j*h;
        float cornerZ = z - w/2 + k*w;

        float sx = screenX(cornerX, cornerY, cornerZ);
        float sy = screenY(cornerX, cornerY, cornerZ);
        float sz = screenZ(cornerX, cornerY, cornerZ);

        if (sz <= 0 || sz >= 1)
        {
          return;
        }

        minX = min(minX, sx);
        maxX = max(maxX, sx);

        minY = min(minY, sy);
        maxY = max(maxY, sy);
      }
    }
  }

  float depth = screenZ(x, -h/2, z);

  //Check the projected building boundaries
  if (mouseX >= minX && mouseX <= maxX &&
      mouseY >= minY && mouseY <= maxY)
  {
    if (depth < closestDepth)
    {
      closestDepth = depth;
      hoveredAd = ad;
    }
  }
}

//Select an advertisement or close the information panel
void mousePressed()
{
  if (showLegend)
  {
    return;
  }

  //Prevent clicks through the information panel
  float panelScale = getPanelScale();
  if (selectedAd != null &&
    mouseX >= width - 370 * panelScale &&
    mouseX <= width - 20 * panelScale &&
    mouseY >= 20 &&
    mouseY <= 20 + 680 * panelScale)
{
  return;
}

  if (hoveredAd != null)
  {
    selectedAd = hoveredAd;
  }
  else
  {
    selectedAd = null;
  }
}

//Highlight an interactive building
void highlightBuilding(float x, float z,
                       float w, float h,
                       color highlightColour)
{
  pushMatrix();
  pushStyle();

  translate(x, -h/2, z);

  noFill();

  //Soft outer glow
  for (int i = 5; i > 0; i--)
  {
    stroke(highlightColour, 25);
    strokeWeight(i * 2);

    box(w + 4, h + 4, w + 4);
  }

  //Bright outline
  stroke(highlightColour);
  strokeWeight(2);

  box(w + 4, h + 4, w + 4);

  popStyle();
  popMatrix();
}
//Display information about the selected advertisement
void displayCityInformation()
{
  pushStyle();
  pushMatrix();

   float panelScale = getPanelScale();

  translate(width - 370 * panelScale, 20);
  scale(panelScale);

  float panelWidth = 350;
  float panelHeight = 680;

  float x = 0;
  float y = 0;

  color accent = selectedAd.getCategoryColour();

  rectMode(CORNER);
  textAlign(LEFT, TOP);

  //Dark translucent panel
  fill(5, 10, 25, 245);
  stroke(accent, 180);
  strokeWeight(1.5);

  rect(x, y, panelWidth, panelHeight, 12);

  //Neon accent line
  noStroke();
  fill(accent);

  rect(x + 20, y + 20, panelWidth - 40, 3);

  //Panel title
  textSize(11);
  fill(100, 210, 255);

  text("CYBER CITY / DATA INSPECTOR",
       x + 20, y + 35);

  //Advertisement ID
  fill(255);
  textSize(23);

  text("ADVERTISEMENT " + selectedAd.id,
       x + 20, y + 58);

  //Advertisement category
  fill(accent);
  textSize(15);

  text(selectedAd.category,
       x + 20, y + 94,
       panelWidth - 40, 40);

  //Attention level
  fill(180, 200, 220);
  textSize(12);

  text("ATTENTION LEVEL",
       x + 20, y + 145);

  fill(accent);
  textSize(18);

  text(selectedAd.attention + " / 5",
       x + 270, y + 140);

  //Attention indicator
  for (int i = 0; i < 5; i++)
  {
    if (i < selectedAd.attention)
    {
      fill(accent);
    }
    else
    {
      fill(35, 45, 65);
    }

    rect(x + 20 + i * 63,
         y + 170, 57, 9, 3);
  }

  //Advertisement information
  float infoY = y + 200;

  infoY = displayCityField("DATE & TIME",
    selectedAd.date + "  " + selectedAd.time,
    x + 20, infoY);

  infoY = displayCityField("MEDIUM",
    selectedAd.medium, x + 20, infoY);

  infoY = displayCityField("RELEVANCE",
    selectedAd.relevance, x + 20, infoY);

  infoY = displayCityField("ENCOUNTERS",
    str(selectedAd.encounters), x + 20, infoY);

  infoY = displayCityField("EMOTIONAL RESPONSE",
    selectedAd.response, x + 20, infoY);

  infoY = displayCityField("TECHNIQUE",
    selectedAd.technique, x + 20, infoY);

  infoY = displayCityField("VISUAL",
    selectedAd.visual, x + 20, infoY);

  infoY = displayCityField("SIZE",
    selectedAd.size, x + 20, infoY);

  infoY = displayCityField("COLOUR",
    selectedAd.colour, x + 20, infoY);

  infoY = displayCityField("CAPTURE METHOD",
    selectedAd.captureMethod, x + 20, infoY);
popMatrix();
  popStyle();
}
//Display a labelled data field
float displayCityField(String label, String value,
                       float x, float y)
{
  textAlign(LEFT, TOP);

  //Field label
  fill(110, 170, 210);
  textSize(10);

  text(label, x, y);

  //Field value
  fill(235, 240, 255);
  textSize(13);

  text(value, x, y + 13, 310, 30);

  return y + 44;
}
//Set an exact 2D screen projection
void setScreenProjection()
{
  float screenCameraZ = (height / 2.0) / tan(PI / 6);

  camera(
    width / 2.0,
    height / 2.0,
    screenCameraZ,
    width / 2.0,
    height / 2.0,
    0,
    0, 1, 0
  );

  ortho(
    -width / 2.0,
     width / 2.0,
    -height / 2.0,
     height / 2.0,
    1, 15000
  );
}
//Calculate the interface scale based on window size
float getPanelScale()
{
  return min(width / 1200.0, height / 700.0);
}

//Display the Cyber City title and navigation controls
void displayCityInterface()
{
  pushStyle();
  pushMatrix();

  float s = getPanelScale();

  scale(s);

  float screenW = width / s;
  float screenH = height / s;

  rectMode(CORNER);
  textAlign(LEFT, TOP);

  //Title background
  noStroke();
  fill(5, 10, 25, 220);
  rect(20, 20, 520, 105, 8);

  //Project name
  fill(100, 210, 255);
  textSize(12);
  text("THE ARCHITECTURE OF ATTENTION", 35, 32);

  //Main title
  fill(255);
  textSize(32);
  text("CYBER CITY", 35, 50);

  //Concept description
  fill(170, 190, 220);
  textSize(12);
  text("An immersive interpretation of the advertising environment",
       35, 96);

  //Navigation background
  fill(5, 10, 25, 230);
  rect(0, screenH - 38, screenW, 38);

  //Navigation instructions
  fill(180, 220, 255);
  textSize(13);
  textAlign(CENTER, CENTER);

  text("WASD: Move   |   ARROWS: Look   |   Q/E: Height   |   R: Reset   |   CLICK: Inspect",
       screenW / 2, screenH - 19);

  popMatrix();
  popStyle();
}
