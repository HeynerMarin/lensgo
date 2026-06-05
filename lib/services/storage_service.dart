import 'package:hive_flutter/hive_flutter.dart';
import '../models/recognition_record.dart';

class StorageService {
  static const String _boxName = 'history';

  Future<void> init() async {
    await Hive.openBox<RecognitionRecord>(_boxName);
  }

  Box<RecognitionRecord> get box => Hive.box<RecognitionRecord>(_boxName);

  Future<void> addRecord(RecognitionRecord record) async {
    await box.add(record);
  }

  Future<void> deleteRecord(int key) async {
    await box.delete(key);
  }

  List<RecognitionRecord> getAllRecords() {
    return box.values.toList();
  }

  void dispose() {
    Hive.close();
  }
}