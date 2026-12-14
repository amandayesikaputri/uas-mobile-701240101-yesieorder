import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/preorder_model.dart';
import '../models/produk_model.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'yesieorder.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE produk (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_produk TEXT NOT NULL,
        kategori TEXT NOT NULL,
        harga INTEGER NOT NULL,
        estimasi_hari INTEGER NOT NULL,
        deskripsi TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE preorder (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        produk_id INTEGER NOT NULL,
        nama_produk TEXT NOT NULL,
        nama_pemesan TEXT NOT NULL,
        kontak_pemesan TEXT NOT NULL,
        jumlah INTEGER NOT NULL,
        total_harga INTEGER NOT NULL,
        catatan TEXT NOT NULL,
        status TEXT NOT NULL,
        tanggal_order TEXT NOT NULL
      )
    ''');

    final initialProducts = [
      const ProdukModel(
        namaProduk: 'Paket Desain Feed & Story Instagram',
        kategori: 'Desain Grafis',
        harga: 75000,
        estimasiHari: 3,
        deskripsi: '9 template/desain konten estetik siap posting + revisi 2x.',
      ),
      const ProdukModel(
        namaProduk: 'Undangan Digital Website & Video',
        kategori: 'Undangan Digital',
        harga: 95000,
        estimasiHari: 4,
        deskripsi: 'Desain custom sesuai tema acara, RSVP interaktif, dan musik.',
      ),
      const ProdukModel(
        namaProduk: 'Editing Video Reels / TikTok / Event',
        kategori: 'Video Editing',
        harga: 85000,
        estimasiHari: 3,
        deskripsi: 'Color grading halus, transisi rapi, dan subtitle/caption.',
      ),
      const ProdukModel(
        namaProduk: 'Poster & Banner Kegiatan / UMKM',
        kategori: 'Desain Grafis',
        harga: 50000,
        estimasiHari: 2,
        deskripsi: 'Cocok untuk promosi event kampus, katalog, atau spanduk.',
      ),
    ];

    for (final item in initialProducts) {
      await db.insert('produk', item.toMap()..remove('id'));
    }
  }

  // --- CRUD PRODUK ---
  Future<List<ProdukModel>> getAllProduk() async {
    final db = await database;
    final maps = await db.query('produk', orderBy: 'id DESC');
    return maps.map((m) => ProdukModel.fromMap(m)).toList();
  }

  Future<int> insertProduk(ProdukModel produk) async {
    final db = await database;
    final map = produk.toMap()..remove('id');
    return db.insert('produk', map);
  }

  Future<int> updateProduk(ProdukModel produk) async {
    final db = await database;
    return db.update(
      'produk',
      produk.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [produk.id],
    );
  }

  Future<int> deleteProduk(int id) async {
    final db = await database;
    return db.delete('produk', where: 'id = ?', whereArgs: [id]);
  }

  // --- CRUD PRE-ORDER ---
  Future<List<PreorderModel>> getAllPreorder() async {
    final db = await database;
    final maps = await db.query('preorder', orderBy: 'id DESC');
    return maps.map((m) => PreorderModel.fromMap(m)).toList();
  }

  Future<int> insertPreorder(PreorderModel order) async {
    final db = await database;
    final map = order.toMap()..remove('id');
    return db.insert('preorder', map);
  }

  Future<int> updatePreorderStatus(int id, String status) async {
    final db = await database;
    return db.update(
      'preorder',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deletePreorder(int id) async {
    final db = await database;
    return db.delete('preorder', where: 'id = ?', whereArgs: [id]);
  }
}