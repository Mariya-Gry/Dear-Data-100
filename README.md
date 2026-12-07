Architecture of Attention 
A personal universe of advertising encounters.

IN1007 Java Programming | Creative Coding | Dear Data 100 | 2026/27

Project Overview
Architecture of Attention is an interactive data visualisation developed in Processing for the Dear Data 100 assignment.

The project explores my everyday encounters with advertising through 105 personal observations collected between 20 October and 29 November 2026.

Each advertisement is represented as an individual planet, with six visual properties communicating different characteristics of the observation.

Motivation and Concept 

The original inspiration came from my own perception of advertising as a collection of individual worlds surrounding us in everyday life.

Each advertisement has its own visual identity, message, purpose and emotional impact. I imagined these advertisements as planets within a personal universe, where some attract more attention, some feel more relevant, and others repeatedly appear in my daily environment.

I was also inspired by online imagery of planets and outer space. Rather than using space purely as a decorative theme, i wanted its visual elements to communicate meaningful information about my personal observations.

I also wanted to reverse the conventional relationship between advertising and the consumer. Instead of advertising systems observing consumers, I became the observer. 

Research Questions
Does greater personal relevance always correspond to a higher level of attention?
Does an advertisement that attracts more attention necessarily produce a positive emotional response?
Does repeated exposure to an advertisement make it more attention-grabbing? How do my advertising encounters differ across categories and advertising mediums?

Data Collection Methodology
I collected 105 advertising observations over a period of 41 days using three methods:
Photographs: capturing advertisements in physical environments.
Screenshots: recording advertisements on digital platforms.
Memory: recording observations retrospectively.

I manually recorded my observations in a structured dataset containing 17 attributes. During development, I organised advertising mediums, categories and emotional responses into broader groups to create a consistent visual encoding system.

Attention was measured subjectively on a scale from 1 to 5, based on my personal impression of each advertisement. 
Personal relevance was classified into three levels : Low was unrelated to my interest or needs. Medium was partially interesting or useful to me. High was directly relevant to my interests or needs.

Emotional responses were classified according to my personal reactions.
The dataset represents my individual experience of advertising rather than an objective measurement of advertising effectiveness.

Visual Encoding 
Each planet represents one advertising observation.

Advertising Category = Planet colour 
Attention level = Planet diameter
Personal relevance = Glow intensity
Advertising medium = Orbital inclination
Number of encounters = Number of satellites
Emotional response = Energy pattern
All 105 observations are displayed simultaneously in a 15 X 7 grid.
A separate Visual Decoding Guide explains the visual language, while an interactive information panel provides access to the detailed characteristics of individual observations.

Interaction and Controls
Hover over a planet = highlight an individual observation.
Click on a planet = open its detailed information panel.
Click again = return to the main visualisation.
Press L = open or close the Visual Decoding Guide.


Programming Structure
The project is developed in Processing using Java and object-oriented programming principles.

The Advertisement class represents an individual advertising observation. Its fields store the original and classified data associated with each advertisement.

The constructor receives a TableRow from the CSV dataset and initialise the object's fields.

An array of 105 Advertisement objects is created from the dataset. Each object uses its own stored data to determine its visual appearance.

The main methods within the class include =

displayPlanet() = renders an individual advertisement as a planet.
getCategoryColour() = determines its colour according to its category.
getGlowIntensity() = determines glow intensity according to personal relevance.
getOrbitAngle() = determines orbital inclination according to advvertising medium.
displayResponse() = draws the energy pattern representing emotional response.
isHovered() = detects interaction with an individual planet.
The class connects each observation's data with its visual representation and interactive behaviour, allowing all 105 observations to be represented without writing separate drawing instructions for every advertisement.

Creative Development = SCAMPER
Throughout the development of Architecture of Attention, I explored different ways of making my data visualisation more expressive, meaningful and interactive.

Substitute = I replaced simple, flat planetary shapes with layered shading, neon lighting and light reflections, creating a more dimensional appearance without using actual 3D models.
Combine = I combined six different data characteristics within a single planetary object.
Adapt = I adapted astronomical elements to represent advertising data and designed the interface to accommodate different screen dimensions.
Modify = I changed the typography, lighting, colour palette and visual appearance of the planets to develop a consistent futuristic identity.
Put to another use = I reused the planetary drawing method in the individual observation panel. More broadly, I repurposed everyday advertising encounters as material for personal reflection.
Eliminate= I separated detailed textual information and the Visual Decoding Guide from the main visualisation to reduce visual clutter.
Reverse = I reversed the usual relationship between advertising and the consumer. Instead of advertisers collecting information about me, I collected information about advertisements to understand my own attention and emotional responses.

How to Run
1. Download or clone this repository
2. Locate the ArchitectureOfAttention folder.
3. Open ArchitectureOfAttention.pde in Processing using Java mode.
4. Ensure that Advertisement.pde and the data folder remain in the sketch folder.
5. Press Run.

Repository Structure
ArchitectureOfAttention = Main project for the Dear Data 100 Part 2 assessment.
CyberCityPrototype = Separate experimental visualisation, not part of the main assessed submission.
Data_processing_Sketch= Earlier development work.
dear_data_sketch = Earlier development work.

References and Inspiration 

Dear Data - Giorgia Lupu and Stefanie Posavec = https://www.dear-data.com/
IN1007 Creative Coding teaching materials.
SCAMPER creative thinking framework introduced in the module.
Processing Reference = https://processing.org/reference/?googsrc=ai-uk
Online planetary imagery and astronomical visual aesthetics.

Acknowledgements
My project is based on the programming concepts covered in the Creative Coding module. I developed my own concept, collected my own data and worked through the implementation.

Font and Licences =
The project uses two typefaces=

Orbitron = Copyright 2018, The Orbitron Project Authors.
Rajdhani = Copyright 2014, Indian Type Foundry.

Both typefaces are distributed under the SIL Open Font License, Version 1.1.
The original licence files are included in the project's data folder.

Futher information = https://openfontlicense.org/



 
