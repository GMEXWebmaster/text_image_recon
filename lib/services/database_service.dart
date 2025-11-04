import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:text_image_recon/models/scan_result.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('scan_results.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _migrateDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE scan_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        imagePath TEXT NOT NULL,
        recognizedText TEXT NOT NULL,
        imageLabels TEXT,
        date TEXT NOT NULL
      )
    ''');
  }
  
  // Migración para agregar imageLabels si la tabla ya existe
  Future<void> _migrateDB(Database db, int oldVersion, int newVersion) async {
    // Migrar desde versión 1 a 2: agregar imageLabels
    if (oldVersion < 2) {
      try {
        await db.execute('ALTER TABLE scan_results ADD COLUMN imageLabels TEXT');
      } catch (e) {
        // Columna ya existe o error, continuar
      }
    }
    
    // Migrar desde versión 2 a 3: asegurar que imageLabels existe y eliminar imageDescription si existe
    if (oldVersion < 3) {
      try {
        // Verificar si imageLabels existe, si no, agregarlo
        final columns = await db.rawQuery('PRAGMA table_info(scan_results)');
        final hasImageLabels = columns.any((col) => col['name'] == 'imageLabels');
        
        if (!hasImageLabels) {
          await db.execute('ALTER TABLE scan_results ADD COLUMN imageLabels TEXT');
        }
        
        // Intentar eliminar imageDescription si existe (ya no se usa)
        final hasImageDescription = columns.any((col) => col['name'] == 'imageDescription');
        if (hasImageDescription) {
          // SQLite no soporta DROP COLUMN directamente, necesitamos recrear la tabla
          await _recreateTableWithoutImageDescription(db);
        }
      } catch (e) {
        // Error en migración, continuar
      }
    }
  }
  
  // Recrear tabla sin imageDescription
  Future<void> _recreateTableWithoutImageDescription(Database db) async {
    // Verificar columnas existentes
    final columns = await db.rawQuery('PRAGMA table_info(scan_results)');
    final hasImageLabels = columns.any((col) => col['name'] == 'imageLabels');
    
    // Crear tabla temporal
    await db.execute('''
      CREATE TABLE scan_results_temp (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        imagePath TEXT NOT NULL,
        recognizedText TEXT NOT NULL,
        imageLabels TEXT,
        date TEXT NOT NULL
      )
    ''');
    
    // Copiar datos - manejar caso donde imageLabels no existe
    if (hasImageLabels) {
      await db.execute('''
        INSERT INTO scan_results_temp (id, imagePath, recognizedText, imageLabels, date)
        SELECT id, imagePath, recognizedText, imageLabels, date
        FROM scan_results
      ''');
    } else {
      await db.execute('''
        INSERT INTO scan_results_temp (id, imagePath, recognizedText, imageLabels, date)
        SELECT id, imagePath, recognizedText, NULL, date
        FROM scan_results
      ''');
    }
    
    // Eliminar tabla vieja
    await db.execute('DROP TABLE scan_results');
    
    // Renombrar tabla temporal
    await db.execute('ALTER TABLE scan_results_temp RENAME TO scan_results');
  }

  Future<int> insertScanResult(ScanResult result) async {
    final db = await database;
    
    // Verificar que la columna imageLabels existe
    final columns = await db.rawQuery('PRAGMA table_info(scan_results)');
    bool hasImageLabels = columns.any((col) => col['name'] == 'imageLabels');
    
    // Si no existe, agregarla
    if (!hasImageLabels) {
      try {
        await db.execute('ALTER TABLE scan_results ADD COLUMN imageLabels TEXT');
        hasImageLabels = true; // Ahora existe
      } catch (e) {
        // Si falla, continuar sin la columna
      }
    }
    
    // Crear mapa solo con columnas que existen
    final dataMap = <String, dynamic>{
      'imagePath': result.imagePath,
      'recognizedText': result.recognizedText,
      'date': result.date.toIso8601String(),
    };
    
    // Agregar imageLabels solo si la columna existe
    if (hasImageLabels) {
      dataMap['imageLabels'] = result.imageLabels;
    }
    
    return await db.insert('scan_results', dataMap);
  }

  Future<List<ScanResult>> getAllScanResults() async {
    final db = await database;
    
    // Verificar que la columna imageLabels existe antes de consultar
    final columns = await db.rawQuery('PRAGMA table_info(scan_results)');
    final hasImageLabels = columns.any((col) => col['name'] == 'imageLabels');
    
    // Si no existe, agregarla
    if (!hasImageLabels) {
      try {
        await db.execute('ALTER TABLE scan_results ADD COLUMN imageLabels TEXT');
      } catch (e) {
        // Si falla, continuar
      }
    }
    
    final maps = await db.query(
      'scan_results',
      orderBy: 'date DESC',
    );

    return List.generate(maps.length, (i) => ScanResult.fromMap(maps[i]));
  }

  Future<ScanResult?> getScanResult(int id) async {
    final db = await database;
    final maps = await db.query(
      'scan_results',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return ScanResult.fromMap(maps.first);
    }
    return null;
  }

  Future<int> deleteScanResult(int id) async {
    final db = await database;
    return await db.delete(
      'scan_results',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteMultipleScanResults(List<int> ids) async {
    if (ids.isEmpty) return 0;
    final db = await database;
    final placeholders = List.filled(ids.length, '?').join(',');
    return await db.delete(
      'scan_results',
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

