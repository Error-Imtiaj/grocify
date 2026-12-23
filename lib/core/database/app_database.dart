import 'package:grocify/core/constants/database_constants.dart';
import 'package:grocify/core/database/database_migration.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';



class AppDatabase {
  Database? _database;

  Future<Database> get database async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }

    _database = await _openDatabase();
    return _database!;
  }

  Future<Database> _openDatabase() async {
    final databaseDirectory = await getDatabasesPath();

    final databasePath = path.join(
      databaseDirectory,
      DatabaseConstants.databaseName,
    );

    return openDatabase(
      databasePath,
      version: DatabaseConstants.databaseVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await DatabaseMigrations.createV1(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        // Add future database migrations here.
        //
        // Example:
        // if (oldVersion < 2) {
        //   await DatabaseMigrations.upgradeToV2(db);
        // }
      },
    );
  }

  Future<void> close() async {
    if (_database != null && _database!.isOpen) {
      await _database!.close();
      _database = null;
    }
  }
}