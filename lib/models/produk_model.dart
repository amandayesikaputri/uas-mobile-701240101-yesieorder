class ProdukModel {
  final int? id;
  final String namaProduk;
  final String kategori;
  final int harga;
  final int estimasiHari;
  final String deskripsi;

  const ProdukModel({
    this.id,
    required this.namaProduk,
    required this.kategori,
    required this.harga,
    required this.estimasiHari,
    required this.deskripsi,
  });

  ProdukModel copyWith({
    int? id,
    String? namaProduk,
    String? kategori,
    int? harga,
    int? estimasiHari,
    String? deskripsi,
  }) {
    return ProdukModel(
      id: id ?? this.id,
      namaProduk: namaProduk ?? this.namaProduk,
      kategori: kategori ?? this.kategori,
      harga: harga ?? this.harga,
      estimasiHari: estimasiHari ?? this.estimasiHari,
      deskripsi: deskripsi ?? this.deskripsi,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama_produk': namaProduk,
      'kategori': kategori,
      'harga': harga,
      'estimasi_hari': estimasiHari,
      'deskripsi': deskripsi,
    };
  }

  factory ProdukModel.fromMap(Map<String, dynamic> map) {
    return ProdukModel(
      id: map['id'] as int?,
      namaProduk: map['nama_produk'] as String,
      kategori: map['kategori'] as String,
      harga: map['harga'] as int,
      estimasiHari: map['estimasi_hari'] as int,
      deskripsi: map['deskripsi'] as String,
    );
  }
}