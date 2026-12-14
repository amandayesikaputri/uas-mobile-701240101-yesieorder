class PreorderModel {
  final int? id;
  final int produkId;
  final String namaProduk;
  final String namaPemesan;
  final String kontakPemesan;
  final int jumlah;
  final int totalHarga;
  final String catatan;
  final String status;
  final String tanggalOrder;

  const PreorderModel({
    this.id,
    required this.produkId,
    required this.namaProduk,
    required this.namaPemesan,
    required this.kontakPemesan,
    required this.jumlah,
    required this.totalHarga,
    required this.catatan,
    required this.status,
    required this.tanggalOrder,
  });

  PreorderModel copyWith({
    int? id,
    int? produkId,
    String? namaProduk,
    String? namaPemesan,
    String? kontakPemesan,
    int? jumlah,
    int? totalHarga,
    String? catatan,
    String? status,
    String? tanggalOrder,
  }) {
    return PreorderModel(
      id: id ?? this.id,
      produkId: produkId ?? this.produkId,
      namaProduk: namaProduk ?? this.namaProduk,
      namaPemesan: namaPemesan ?? this.namaPemesan,
      kontakPemesan: kontakPemesan ?? this.kontakPemesan,
      jumlah: jumlah ?? this.jumlah,
      totalHarga: totalHarga ?? this.totalHarga,
      catatan: catatan ?? this.catatan,
      status: status ?? this.status,
      tanggalOrder: tanggalOrder ?? this.tanggalOrder,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'produk_id': produkId,
      'nama_produk': namaProduk,
      'nama_pemesan': namaPemesan,
      'kontak_pemesan': kontakPemesan,
      'jumlah': jumlah,
      'total_harga': totalHarga,
      'catatan': catatan,
      'status': status,
      'tanggal_order': tanggalOrder,
    };
  }

  factory PreorderModel.fromMap(Map<String, dynamic> map) {
    return PreorderModel(
      id: map['id'] as int?,
      produkId: map['produk_id'] as int,
      namaProduk: map['nama_produk'] as String,
      namaPemesan: map['nama_pemesan'] as String,
      kontakPemesan: map['kontak_pemesan'] as String,
      jumlah: map['jumlah'] as int,
      totalHarga: map['total_harga'] as int,
      catatan: map['catatan'] as String,
      status: map['status'] as String,
      tanggalOrder: map['tanggal_order'] as String,
    );
  }
}