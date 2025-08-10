import 'package:sqlite3/sqlite3.dart';

extension SqliteExtesion on ResultSet {
  List<Map<String, dynamic>> toMap() {
    List<Map<String, dynamic>> result = [];
    for (int i = 0; i < rows.length; i++) {
      Map<String, dynamic> temp = {};
      for (int j = 0; j < rows[i].length; j++) {
        temp[columnNames[j]] = rows[i][j];
      }
      result.add(temp);
    }
    return result;
  }
}
