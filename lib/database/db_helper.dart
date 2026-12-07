import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/menu_model.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._init();
  static Database? _database;

  DbHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('katalog_kuliner.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE menu (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kategori TEXT NOT NULL,
        harga INTEGER NOT NULL,
        deskripsi TEXT NOT NULL,
        gambarUrl TEXT NOT NULL
      )
    ''');

    await db.insert('menu', {
      'nama': 'Es Kopi Susu Gula Aren',
      'kategori': 'Minuman',
      'harga': 18000,
      'deskripsi': 'Perpaduan espresso robusta pilihan, susu segar creamy, dan gula aren organik asli.',
      'gambarUrl': 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=600'
    });
    await db.insert('menu', {
      'nama': 'Nasi Goreng Kampung Spesial',
      'kategori': 'Makanan Berat',
      'harga': 25000,
      'deskripsi': 'Nasi goreng bumbu rempah tradisional dengan suwiran ayam kampung, telur mata sapi, dan kerupuk.',
      'gambarUrl': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600'
    });
    await db.insert('menu', {
      'nama': 'Croissant Cokelat Almond',
      'kategori': 'Camilan',
      'harga': 22000,
      'deskripsi': 'Pastry renyah berlapis mentega dengan isian lelehan cokelat hitam dan taburan kacang almond panggang.',
      'gambarUrl': 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=600'
    });
  }

  Future<int> insertMenu(MenuModel menu) async {
    final db = await instance.database;
    return await db.insert('menu', menu.toMap());
  }

  Future<List<MenuModel>> getAllMenu() async {
    final db = await instance.database;
    final result = await db.query('menu', orderBy: 'id DESC');
    return result.map((json) => MenuModel.fromMap(json)).toList();
  }

  Future<int> updateMenu(MenuModel menu) async {
    final db = await instance.database;
    return await db.update(
      'menu',
      menu.toMap(),
      where: 'id = ?',
      whereArgs: [menu.id],
    );
  }

  Future<int> deleteMenu(int id) async {
    final db = await instance.database;
    return await db.delete(
      'menu',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
