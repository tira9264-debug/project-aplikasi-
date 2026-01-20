class MateriModel {
  final String namaMateri;
  final String tumnaal;
  final String url;
  final String modulUrl;

  MateriModel({
    required this.namaMateri,
    required this.tumnaal,
    required this.url,
    required this.modulUrl,
  });

  factory MateriModel.fromMap(Map<String, dynamic> data) {
    return MateriModel(
      namaMateri: data['nama_materi'],
      tumnaal: data['tumnaal'],
      url: data['url'],
      modulUrl: data['modul_url'],
    );
  }
}
