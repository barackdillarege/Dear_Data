class CsvData {
  String[] data;
  String[][] items;
  CsvData(String fileName) {
    data = loadStrings(fileName);
    items = new String[data.length][];
    for (int i = 0; i < data.length; i++) {
      String[] line = split(data[i], ',');
      items[i] = new String [line.length];
      for (int j = 0; j<line.length; j++) {
        items[i][j] = line[j];
        print(i,j,line[j]);
      }
    }
  }
}
