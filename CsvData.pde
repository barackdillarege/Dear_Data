class CsvData {
  String[] data;
  String[][] items;
  float[] ballX;
  float[] ballY;
  float[] ballSize;

  // Run the CSV inside processing
  CsvData(String fileName) {
    data = loadStrings(fileName);
    items = new String[data.length][];
    for (int i = 0; i < data.length; i++) {
      String[] line = split(data[i], ',');
      items[i] = new String [line.length];
      for (int j = 0; j<=4; j++) {
        items[i][j] = line[j];
      }
    }
  }
  void ball() {
    int halfX = width/2;
    int halfY = height/2;
    ellipseMode(CENTER);
    ballX = new float[data.length];
    ballY = new float[data.length];
    ballSize = new float[data.length];

    for (int i = 0; i<data.length; i++) {
      // First Quadrant
      if ("1".equals(items[i][0])) {
        ballX[i] = random(0+25, halfX-25);
        ballY[i] = random(0+25, halfY-25);
      }
      // Second Quadrant
      if ("2".equals(items[i][0])) {
        ballX[i] = random(halfX+25, width-25);
        ballY[i] = random(0+25, halfY-25);
      }
      // Third Quadrant
      if ("3".equals(items[i][0])) {
        ballX[i] = random(0+25, halfX-25);
        ballY[i] = random(halfY+25, height-25);
      }
      // Fourth Quadrant
      if ("4".equals(items[i][0])) {
        ballX[i] = random(halfX+25, width-25);
        ballY[i] = random(halfY+25, height-25);
      }
    }
    line(0, halfY, width, halfY);
    line(halfX, 0, halfX, height);
  }
  void ballColor(int colour) {
    if ("Neutral".equals(items[colour][3])) {
      fill(0, 0, 255);
    }
    if ("Angry".equals(items[colour][3])) {
      fill(255, 0, 0);
    }
    if ("Happy".equals(items[colour][3])) {
      fill(0, 255, 0);
    }
    if ("Tired".equals(items[colour][3])) {
      fill(155);
    }
    if ("Hungry".equals(items[colour][3])) {
      fill(255, 255, 0);
    }
    if ("Sad".equals(items[colour][3])) {
      fill(225, 0, 225);
    }
  }


  void Drawing() {
    ball();
    for (int d = 0; d <data.length; d++) {
      ballSize[d] = map(float(items[d][4]), 0, 10, 3, 50);
      ballColor(d);
      circle(ballX[d], ballY[d], ballSize[d]);
    }
  }
}
