import 'dart:async';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast.dart';
import 'package:sembast/sembast_io.dart';
import 'package:sembast_web/sembast_web.dart';

class LocalDatabase {
  LocalDatabase._();

  static final LocalDatabase instance = LocalDatabase._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    if (DatabaseFactoryWeb.instance.supportsDatabase) {
      _database = await databaseFactoryWeb.openDatabase('billing_app.db');
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final dbPath = '${directory.path}${Platform.pathSeparator}billing_app.db';
      _database = await databaseFactoryIo.openDatabase(dbPath);
    }

    return _database!;
  }

  Future<T> transaction<T>(Future<T> Function(Database db) action) async {
    final db = await database;
    return action(db);
  }
}
