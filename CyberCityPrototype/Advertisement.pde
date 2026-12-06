class Advertisement
{
  //Original data
  String id;
  String date;
  String time;
  String medium;
  String category;
  String technique;
  String visual;
  String size;
  String colour;
  String relevance;
  String response;
  int attention;
  int encounters;
  String captureMethod;
  
  //Classified data
  String mediumGroup;
  String categoryGroup;
  String responseGroup;
  
  //Constructor
    Advertisement(TableRow row)
  {
    id = row.getString("id");
    date = row.getString("date");
    time = row.getString("time");
    medium = row.getString("medium");
    category = row.getString("category");
    technique = row.getString("technique");
    visual = row.getString("visual");
    size = row.getString("size");
    colour = row.getString("colour");
    relevance = row.getString("relevance");
    response = row.getString("response");
    attention = row.getInt("attention");
    encounters = row.getInt("encounters");
    captureMethod = row.getString("capture_method");
    
    mediumGroup = row.getString("medium_group");
    categoryGroup = row.getString("category_group");
    responseGroup = row.getString("response_group");
  }
  //Drawing an advertisement as a planet
  void displayPlanet(float x, float y)
  {
    float diameter = map(attention, 1, 5, 20, 50);
    
    color planetColour = getCategoryColour();
    
    //Glow intensity represents personal relevance
    float glowIntensity = 8;
    
    if (relevance.equals("low"))
    {
      glowIntensity = 3;
    }
    else if (relevance.equals("medium"))
    {
      glowIntensity = 8;
    }
    else if (relevance.equals("high"))
    {
      glowIntensity = 16;
    }
    
    noStroke();
    
    //Glow represents personal relevance
    for (int i = 12; i > 0; i--)
    {
      fill(planetColour, getGlowIntensity());
      circle(x, y, diameter + i * 2);
    }
    
    //Planet surface and shading
    for (int i = 20; i > 0; i--)
    {
      float amount = map(i, 20, 1, 0, 1);
      
      color shade = lerpColor(
      lerpColor(planetColour, color(5, 8, 20), 0.65),
      planetColour,
      amount
      );
      
      fill(shade);
      
      float layerSize = diameter * i / 20;
      
      circle(
      x - amount * diameter/5,
      y - amount * diameter/5,
      layerSize
      );
    }
    
    //Light reflection
    fill(255, 255, 255, 90);
    circle(
    x - diameter/5,
    y - diameter/5,
    diameter/5
    );
    
    //Tilted orbital ring
    pushMatrix();
    
    translate(x, y);
    rotate(getOrbitAngle());
    
    noFill();
    
    stroke(planetColour, 50);
    strokeWeight(4);
    ellipse(0, 0, diameter + 16, diameter/2);
    
    stroke(planetColour, 230);
    strokeWeight(1);
    ellipse(0, 0, diameter + 16, diameter/2);
    
    popMatrix();
  
  //Satellites represent repeated advertisement encounters
  float orbitRadius = diameter / 2 + 10;
  
  noStroke();
  
  for (int i = 0; i < encounters; i++)
  {
    float angle = TWO_PI * i / encounters;
    
    float satelliteX = x + cos(angle) * orbitRadius;
    float satelliteY = y + sin(angle) * orbitRadius;
    
    fill(planetColour, 40);
    circle(satelliteX, satelliteY, 10);
    
    fill(planetColour);
    circle(satelliteX, satelliteY, 5);
    
    fill(255, 220);
    circle(satelliteX, satelliteY, 2);
  }
  
  //Display emotional response 
  displayResponse(x, y, diameter);
  
  //Highlight the planet when the mouse is over it
  if (selectedAd == null && !showLegend && isHovered(x, y))
  {
    noFill();
    stroke(255, 220);
    strokeWeight(2);
    circle(x, y, diameter + 24);
  }
  }
  //Check whether the mouse is over the planet
  boolean isHovered(float x, float y)
  {
    float diameter = map(attention, 1, 5, 20, 50);
    
    float mx = (mouseX - offsetX) / interfaceScale;
    float my = (mouseY - offsetY) / interfaceScale;
    
    return dist(mx, my, x, y) < diameter / 2 + 8;
  }
  //Orbit angle represents the advertisement medium
  float getOrbitAngle()
  {
    if (mediumGroup.equals("social_media"))
    {
      return radians(-60);
    }
    else if (mediumGroup.equals("transport"))
    {
      return radians(-30);
    }
    else if (mediumGroup.equals("outdoor"))
    {
      return radians(0);
    }
    else if (mediumGroup.equals("email"))
    {
      return radians(30);
    }
    else if (mediumGroup.equals("campus"))
    {
      return radians(60);
    }
    else if (mediumGroup.equals("web_app"))
    {
      return radians(90);
    }
    
    return 0;
  }
  //Return glow intensity based on personal relevance
  float getGlowIntensity()
  {
    if (relevance.equals("low"))
    {
      return 4;
    }
    else if (relevance.equals("medium"))
    {
      return 10;
    }
    else if (relevance.equals("high"))
    {
      return 20;
    }
    
    return 8;
  }
  //Draw an energy pattern based on emotional response
 void displayResponse(float x, float y, float diameter)
 {
   float radius = diameter / 2 + 5;
   
   noFill();
   stroke(220, 230, 255, 180);
   strokeWeight(1);
   
   if (responseGroup.equals("positive"))
   { 
     //Light rays
     for (int i = 0; i < 6; i++)
     {
       float angle = TWO_PI * i / 6;
       
       line(
       x + cos(angle) * radius,
       y + sin(angle) * radius,
       x + cos(angle) * (radius + 5),
       y + sin(angle) * (radius + 5)
       );
     }
   }
   else if (responseGroup.equals("negative"))
   {
     //Irregular energy field
     beginShape();
     
     for (int i = 0; i < 16; i++)
     {
       float angle = TWO_PI * i / 16;
       float r = radius;
       
       if (i % 2 == 0)
       {
         r = radius + 4;
       }
       
       vertex(x + cos(angle) * r,
       y + sin(angle) * r);
     }
     endShape(CLOSE);
   }
   else if (responseGroup.equals("curious"))
   {
     // Dashed energy ring
     for (int i = 0; i < 12; i++)
     {
       float angle = TWO_PI * i /12;
       
       arc(x, y, radius * 2, radius * 2,
       angle, angle + 0.15);
     }
   }
   else if (responseGroup.equals("desire"))
   {
     //Double energy ring
     circle(x, y, radius * 2);
     circle(x, y, radius * 2 + 6);
   }
   else if (responseGroup.equals("mixed"))
   {
     //Half continuous, half dashed ring
     arc(x, y, radius * 2, radius * 2, 0, PI);
     
     for (int i = 0; i < 6; i++)
     {
       float angle = PI + PI * i / 6;
       
       arc(x, y, radius * 2, radius * 2,
       angle, angle + 0.2);
     }
   }
 }
   // Return a colour based on the advertisement category
   color getCategoryColour()
   {
     if (categoryGroup.equals("food_drink"))
     return color(255, 100, 132);
     
     else if (categoryGroup.equals("entertainment_culture"))
     return color(168, 121, 255);
     
     else if (categoryGroup.equals("home_property"))
     return color(54, 214, 231);
     
     else if (categoryGroup.equals("fashion"))
     return color(255, 180, 94);
     
     else if (categoryGroup.equals("technology"))
     return color(95, 136, 255);
     
     else if (categoryGroup.equals("community_public"))
     return color(104, 214, 160);
     
     else if (categoryGroup.equals("education_career"))
     return color(248, 221, 112);
     
     else if (categoryGroup.equals("beauty"))
     return color(231, 133, 213);
     
     else if (categoryGroup.equals("health_fitness"))
     return color(255, 121, 87);
     
     else if (categoryGroup.equals("retail"))
     return color(179, 222, 104);
     
     else if (categoryGroup.equals("finance"))
     return color(99, 183, 186);
     
     else if (categoryGroup.equals("gambling"))
     return color(210, 82, 130);
     
     else if (categoryGroup.equals("travel"))
     return color(165, 182, 255);
     
     else
     return color(180, 183, 197);
   }
   
   //Building height represents attention
float getBuildingHeight()
{
  return map(attention, 1, 5, 90, 450);
}
 //Building width represents personal relevance
float getBuildingWidth()
{
  if (relevance.equals("low"))
  {
    return 80;
  }
  else if (relevance.equals("medium"))
  {
    return 115;
  }
  else if (relevance.equals("high"))
  {
    return 150;
  }

  return 115;
}

//City district represents advertisement medium
int getDistrict()
{
  if (mediumGroup.equals("social_media"))
  {
    return 0;
  }
  else if (mediumGroup.equals("transport"))
  {
    return 1;
  }
  else if (mediumGroup.equals("outdoor"))
  {
    return 2;
  }
  else if (mediumGroup.equals("email"))
  {
    return 3;
  }
  else if (mediumGroup.equals("campus"))
  {
    return 4;
  }
  else if (mediumGroup.equals("web_app"))
  {
    return 5;
  }

  return -1;
}
 }
