import '../models/sow_model.dart';

class SowService {
  static final List<SOWModel> daftarSow = [];

  static void tambahData(SOWModel data) {
    daftarSow.add(data);
  }

  static List<SOWModel> getData() {
    return daftarSow;
  }
}
