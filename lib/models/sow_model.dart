class SOWModel {
  final String nomor;
  final String cabang;
  final String kendala;
  final String deskripsi;
  final String teknisi;
  final String tanggal;
  final String jam;
  final String status;

  SOWModel({
    required this.nomor,
    required this.cabang,
    required this.kendala,
    required this.deskripsi,
    required this.teknisi,
    required this.tanggal,
    required this.jam,
    this.status = "OPEN",
  });
}
