import 'package:hive/hive.dart';

part 'recognition_record.g.dart';

@HiveType(typeId: 0)
class RecognitionRecord extends HiveObject {
  @HiveField(0)
  String label;

  @HiveField(1)
  double confidence;

  @HiveField(2)
  DateTime timestamp;

  RecognitionRecord({
    required this.label,
    required this.confidence,
    required this.timestamp,
  });
}