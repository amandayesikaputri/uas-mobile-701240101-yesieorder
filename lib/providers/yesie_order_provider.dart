import 'package:flutter/foundation.dart';
import '../models/preorder_model.dart';
import '../models/produk_model.dart';
import '../services/database_helper.dart';

class YesieOrderProvider extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<ProdukModel> _produkList = [];
  List<PreorderModel> _preorderList = [];
  String _selectedKategori = 'Semua';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<ProdukModel> get produkList => _filteredProduk();
  List<ProdukModel> get semuaProduk => List.unmodifiable(_produkList);
  List<PreorderModel> get preorderList => List.unmodifiable(_preorderList);
  String get selectedKategori => _selectedKategori;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<String> get kategoriList {
    final setKategori = <String>{'Semua'};
    for (final item in _produkList) {
      if (item.kategori.trim().isNotEmpty) {
        setKategori.add(item.kategori.trim());
      }
    }
    return setKategori.toList();
  }

  List<ProdukModel> _filteredProduk() {
    return _produkList.where((item) {
      final cocokKategori =
          _selectedKategori == 'Semua' || item.kategori == _selectedKategori;
      final query = _searchQuery.trim().toLowerCase();
      final cocokQuery = query.isEmpty ||
          item.namaProduk.toLowerCase().contains(query) ||
          item.deskripsi.toLowerCase().contains(query) ||
          item.kategori.toLowerCase().contains(query);
      return cocokKategori && cocokQuery;
    }).toList();
  }

  Future<void> loadAllData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _produkList = await _dbHelper.getAllProduk();
      _preorderList = await _dbHelper.getAllPreorder();
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setKategori(String kategori) {
    _selectedKategori = kategori;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<bool> tambahProduk(ProdukModel produk) async {
    _errorMessage = null;
    try {
      await _dbHelper.insertProduk(produk);
      _produkList = await _dbHelper.getAllProduk();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah produk: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> ubahProduk(ProdukModel produk) async {
    if (produk.id == null) return false;
    _errorMessage = null;
    try {
      await _dbHelper.updateProduk(produk);
      _produkList = await _dbHelper.getAllProduk();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal memperbarui produk: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> hapusProduk(int id) async {
    _errorMessage = null;
    try {
      await _dbHelper.deleteProduk(id);
      _produkList = await _dbHelper.getAllProduk();
      if (_selectedKategori != 'Semua' &&
          !_produkList.any((p) => p.kategori == _selectedKategori)) {
        _selectedKategori = 'Semua';
      }
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus produk: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> buatPreorder({
    required ProdukModel produk,
    required String namaPemesan,
    required String kontakPemesan,
    required int jumlah,
    required String catatan,
  }) async {
    if (produk.id == null) return false;
    _errorMessage = null;
    try {
      final now = DateTime.now();
      final tanggalFormatted =
          '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      final order = PreorderModel(
        produkId: produk.id!,
        namaProduk: produk.namaProduk,
        namaPemesan: namaPemesan.trim(),
        kontakPemesan: kontakPemesan.trim(),
        jumlah: jumlah,
        totalHarga: produk.harga * jumlah,
        catatan: catatan.trim(),
        status: 'Menunggu Konfirmasi',
        tanggalOrder: tanggalFormatted,
      );

      await _dbHelper.insertPreorder(order);
      _preorderList = await _dbHelper.getAllPreorder();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal membuat pre-order: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> ubahStatusPreorder(int id, String statusBaru) async {
    _errorMessage = null;
    try {
      await _dbHelper.updatePreorderStatus(id, statusBaru);
      _preorderList = await _dbHelper.getAllPreorder();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal memperbarui status order: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> hapusPreorder(int id) async {
    _errorMessage = null;
    try {
      await _dbHelper.deletePreorder(id);
      _preorderList = await _dbHelper.getAllPreorder();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus order: $e';
      notifyListeners();
      return false;
    }
  }
}