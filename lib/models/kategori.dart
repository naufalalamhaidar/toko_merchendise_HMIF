class Kategori {
  final int id;
  final String nama;
  final String deskripsi;

  Kategori({required this.id, required this.nama, required this.deskripsi});

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: json['id'],
      nama: json['nama'],
      deskripsi: json['deskripsi'],
    );
  }
}