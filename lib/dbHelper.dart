import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

late Database database;

Future<void> openDb() async {
  final path = join(
    await getDatabasesPath(),
    'rent_a_car.db',
  );
  database = await openDatabase(
    path,
    version: 1,
    onConfigure: enableForeignKeys,
    onCreate: createTables,
  );
}

// SQLite does not check foreign keys unless we turn them on
Future<void> enableForeignKeys(Database db) async {
  await db.execute('PRAGMA foreign_keys = ON');
}

// runs only the first time, when rent_a_car.db is created
Future<void> createTables(
  Database db,
  int version,
) async {
  await db.execute('''
    CREATE TABLE Car(
      carId INTEGER PRIMARY KEY AUTOINCREMENT,
      brand TEXT NOT NULL,
      model TEXT NOT NULL,
      year INTEGER NOT NULL,
      plateNo TEXT NOT NULL,
      color TEXT NOT NULL,
      dailyRate REAL NOT NULL,
      status TEXT NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE Customer(
      customerId INTEGER PRIMARY KEY AUTOINCREMENT,
      customerName TEXT NOT NULL,
      customerPhone TEXT NOT NULL,
      customerLicense TEXT NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE Rental(
      rentalId INTEGER PRIMARY KEY AUTOINCREMENT,
      carId INTEGER NOT NULL,
      customerId INTEGER NOT NULL,
      rentalDate TEXT NOT NULL,
      expectedReturnDate TEXT NOT NULL,
      status TEXT NOT NULL,
      FOREIGN KEY (carId) REFERENCES Car(carId),
      FOREIGN KEY (customerId) REFERENCES Customer(customerId)
    )
  ''');
}
