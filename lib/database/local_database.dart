import '../models/sow_model.dart';

class DatabaseHelper {
  static final List<SOWModel> _data = [];

  static List<SOWModel> getData() {
    return _data;
  }

  static void tambahData(SOWModel sow) {
    _data.add(sow);
  }

  static void hapusSemua() {
    _data.clear();
  }
}
