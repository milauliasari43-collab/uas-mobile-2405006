class MenuModel {
  final int? id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
  final String gambarUrl;

  MenuModel({
    this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
    required this.gambarUrl,
  });

  factory MenuModel.fromMap(Map<String, dynamic> map) {
    return MenuModel(
      id: map['id'],
      nama: map['nama'],
      kategori: map['kategori'],
      harga: map['harga'],
      deskripsi: map['deskripsi'],
      gambarUrl: map['gambarUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kategori': kategori,
      'harga': harga,
      'deskripsi': deskripsi,
      'gambarUrl': gambarUrl,
    };
  }
}