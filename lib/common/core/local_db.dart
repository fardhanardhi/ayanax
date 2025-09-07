import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDb {
  LocalDb.privateConstructor();

  static final LocalDb instance = LocalDb.privateConstructor();

  final _databaseName = 'test_database.db';
  final _databaseVersion = 1;

  static Database? _database;

  Future<Database?> get database async {
    if (_database != null) {
      return _database;
    } else {
      _database = await _initDatabase();
      return _database;
    }
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    // await deleteDatabase(path);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: onCreate,
    );
  }

  Future onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE user(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            username TEXT,
            password TEXT
          )
          ''');

    // await db.execute('''
    //       INSERT INTO user VALUES(NULL,	"Adan", "adan", "adan");
    //       ''');

    await db.execute('''
          CREATE TABLE people(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            height TEXT,
            mass TEXT,
            hair_color TEXT,
            skin_color TEXT,
            eye_color TEXT,
            birth_year TEXT,
            gender TEXT,
            homeworld TEXT,
            created DATETIME,
            edited DATETIME,
            url TEXT,
            favorite INTEGER DEFAULT 0
          )
          ''');

    await db.execute('''
          CREATE TABLE launch(
            id TEXT PRIMARY KEY,
            patch TEXT,
            flickr TEXT,
            rocket TEXT,
            launchpad TEXT,
            flight_number INTEGER,
            name TEXT,
            date_utc TEXT,
            date_local TEXT,
            upcoming INTEGER
          )
          ''');

    await db.execute('''
          CREATE TABLE armada(
            id TEXT PRIMARY KEY,
            type TEXT,
            mass INTEGER,
            image TEXT,
            name TEXT,
            active INTEGER,
            cost_per_launch INTEGER,
            success_rate_pct INTEGER,
            year TEXT,
            home TEXT,
            favorite INTEGER DEFAULT 0
          )
          ''');
  }
}
