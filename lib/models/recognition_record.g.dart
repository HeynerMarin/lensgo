// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recognition_record.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecognitionRecordAdapter extends TypeAdapter<RecognitionRecord> {
  @override
  final int typeId = 0;

  @override
  RecognitionRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecognitionRecord(
      label: fields[0] as String,
      confidence: fields[1] as double,
      timestamp: fields[2] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, RecognitionRecord obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.label)
      ..writeByte(1)
      ..write(obj.confidence)
      ..writeByte(2)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecognitionRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
