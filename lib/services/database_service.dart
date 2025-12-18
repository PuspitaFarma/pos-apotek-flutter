import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/models.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  DatabaseService._internal();

  factory DatabaseService() {
    return _instance;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initializeDB();
    return _database!;
  }

  Future<Database> _initializeDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'apotek.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            code TEXT UNIQUE NOT NULL,
            category TEXT NOT NULL,
            quantity INTEGER NOT NULL,
            buyPrice REAL NOT NULL,
            sellPrice REAL NOT NULL,
            unit TEXT NOT NULL,
            createdAt TEXT NOT NULL,
            updatedAt TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE sales (
            id TEXT PRIMARY KEY,
            items TEXT NOT NULL,
            totalAmount REAL NOT NULL,
            paidAmount REAL NOT NULL,
            change REAL NOT NULL,
            paymentMethod TEXT NOT NULL,
            createdAt TEXT NOT NULL,
            notes TEXT
          )
        ''');
      },
    );
  }

  // Product Methods
  Future<void> addProduct(Product product) async {
    final db = await database;
    await db.insert('products', product.toMap());
  }

  Future<List<Product>> getProducts() async {
    final db = await database;
    final result = await db.query('products');
    return result.map((e) => Product.fromMap(e)).toList();
  }

  Future<Product?> getProductByCode(String code) async {
    final db = await database;
    final result = await db.query(
      'products',
      where: 'code = ?',
      whereArgs: [code],
    );
    return result.isEmpty ? null : Product.fromMap(result.first);
  }

  Future<void> updateProduct(Product product) async {
    final db = await database;
    await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<void> deleteProduct(String id) async {
    final db = await database;
    await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Sale Methods
  Future<void> saveSale(Sale sale) async {
    final db = await database;
    await db.insert('sales', {
      'id': sale.id,
      'items': sale.items.map((e) => e.toMap()).toString(),
      'totalAmount': sale.totalAmount,
      'paidAmount': sale.paidAmount,
      'change': sale.change,
      'paymentMethod': sale.paymentMethod.name,
      'createdAt': sale.createdAt.toIso8601String(),
      'notes': sale.notes,
    });
  }

  Future<List<Sale>> getSales({int limit = 100}) async {
    final db = await database;
    final result = await db.query(
      'sales',
      orderBy: 'createdAt DESC',
      limit: limit,
    );
    return result.map((e) {
      return Sale(
        id: e['id'] as String,
        items: [],
        totalAmount: (e['totalAmount'] as num).toDouble(),
        paidAmount: (e['paidAmount'] as num).toDouble(),
        change: (e['change'] as num).toDouble(),
        paymentMethod: PaymentMethod.values.firstWhere(
          (p) => p.name == e['paymentMethod'],
        ),
        createdAt: DateTime.parse(e['createdAt'] as String),
        notes: e['notes'] as String?,
      );
    }).toList();
  }
}
