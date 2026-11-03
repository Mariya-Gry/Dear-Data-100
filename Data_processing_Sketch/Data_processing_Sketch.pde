// AdCity : every advert I saw = one building
// Dear Data 100 - first try
// Needs ads.csv dragged into the sketch window.

Table table;
ArrayList<Ad> ads = new ArrayList<Ad>();
float groundY;

void setup() {
  size(1200, 500);
  groundY = height - 60;
  textSize(11);

  table = loadTable("ads.csv", "header");

  float x = 30;
  int lastDay = -1;

  for (TableRow row : table.rows()) {
    String date = row.getString("date");
    int day = int(date.substring(8, 10)) - 20;

    if (lastDay != -1 && day != lastDay) {
      x += 30;
    }
    lastDay = day;

    Ad a = new Ad(row, x, day);
    ads.add(a);
    x += a.w + 6;
  }
}

void draw() {
  background(20, 24, 48);

  noStroke();
  fill(40, 40, 60);
  rect(0, groundY, width, height - groundY);

  String tip = "";
  int lastDay = -1;

  for (Ad a : ads) {
    a.draw();

    if (a.day != lastDay) {
      fill(200);
      textAlign(LEFT, TOP);
      text(a.dateLabel, a.x, groundY + 8);
      lastDay = a.day;
    }

    if (a.isMouseIn()) {
      tip = a.info();
    }
  }

  fill(255);
  textAlign(LEFT, TOP);
  if (!tip.equals("")) {
    text(tip, 20, 15);
  } else {
    text("height = attention | width = size | lit windows = relevance | blue = digital, orange = street/print", 20, 15);
  }
}

class Ad {
  float x, w, h, y;
  int day;
  String medium, category, response, dateLabel;
  boolean isDigital;
  boolean[] lit;
  int cols, rows;

  Ad(TableRow row, float x, int day) {
    this.x = x;
    this.day = day;
    medium = row.getString("medium");
    category = row.getString("category");
    response = row.getString("response");
    dateLabel = "Oct " + (20 + day);

    String s = row.getString("size");
    if (s.equals("small")) {
      w = 12;
    } else if (s.equals("medium")) {
      w = 18;
    } else if (s.equals("large")) {
      w = 24;
    } else {
      w = 28;
    }

    int attention = row.getInt("attention");
    h = map(attention, 1, 5, 50, 300);
    y = groundY - h;

    String m = medium.toLowerCase();
    isDigital = m.contains("pinterest") || m.contains("instagram") || m.contains("tiktok")
      || m.contains("gmail") || m.contains("youtube") || m.contains("whatsapp")
      || m.contains("website") || m.contains("shop") || m.contains("banner");

    String rel = row.getString("relevance");
    float chance = 0.25;
    if (rel.equals("medium")) {
      chance = 0.55;
    } else if (rel.equals("high")) {
      chance = 0.9;
    }

    cols = int((w - 3) / 6);
    rows = int((h - 6) / 8);
    lit = new boolean[cols * rows];
    for (int i = 0; i < lit.length; i++) {
      lit[i] = random(1) < chance;
    }
  }

  void draw() {
    noStroke();
    if (isDigital) {
      fill(70, 110, 200);
    } else {
      fill(220, 130, 60);
    }
    rect(x, y, w, h);

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if (lit[r * cols + c]) {
          fill(255, 225, 120);
        } else {
          fill(40, 40, 60);
        }
        rect(x + 3 + c * 6, y + 5 + r * 8, 3, 4);
      }
    }
  }

  boolean isMouseIn() {
    return mouseX > x && mouseX < x + w && mouseY > y && mouseY < groundY;
  }

  String info() {
    return medium + " | " + category + " | felt: " + response;
  }
}
