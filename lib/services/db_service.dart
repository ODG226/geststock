import 'package:geststock/models/client.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBService {
  static Database? _db;

  static Future<Database> get db async {
    _db ??= await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    final path = join(await getDatabasesPath(), 'erp_app.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE clients(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nom TEXT,
            email TEXT
          )
        ''');
      },
    );
  }

  static Future<void> insertClient(Client client) async {
    final dbClient = await db;
    await dbClient.insert('clients', client.toMap());
  }

  static Future<List<Client>> getClients() async {
    final dbClient = await db;
    final maps = await dbClient.query('clients');
    return maps.map((e) => Client.fromMap(e)).toList();
  }
}