CsvData data;

void setup() {
  size(1200, 900);
  background(35, 31, 71);

  data = new CsvData("Emotions.csv");
  data.Drawing();

}
