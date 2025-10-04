import 'package:sembast/sembast.dart';
import '../models/note.dart';

// Conditional imports for different platforms
import 'database_factory_stub.dart'
    if (dart.library.io) 'database_factory_io.dart'
    if (dart.library.html) 'database_factory_web.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Database? _database;
  final _store = intMapStoreFactory.store('notes');

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = 'notes.db';
    final factory = getDatabaseFactory();
    return await factory.openDatabase(dbPath);
  }

  // Create
  Future<int> insertNote(Note note) async {
    final db = await database;
    return await _store.add(db, note.toMap());
  }

  // Read all
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final finder = Finder(sortOrders: [SortOrder('updatedAt', false)]);
    final snapshots = await _store.find(db, finder: finder);
    
    return snapshots.map((snapshot) {
      return Note.fromMap(
        snapshot.value,
        snapshot.key,
      );
    }).toList();
  }

  // Read one
  Future<Note?> getNote(int id) async {
    final db = await database;
    final snapshot = await _store.record(id).get(db);
    if (snapshot == null) return null;
    return Note.fromMap(snapshot, id);
  }

  // Update
  Future<void> updateNote(Note note) async {
    final db = await database;
    await _store.record(note.id!).update(db, note.toMap());
  }

  // Delete
  Future<void> deleteNote(int id) async {
    final db = await database;
    await _store.record(id).delete(db);
  }

  // Delete all
  Future<void> deleteAllNotes() async {
    final db = await database;
    await _store.delete(db);
  }
}