// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drawing_board_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DrawingBoardModelAdapter extends TypeAdapter<DrawingBoardModel> {
  @override
  final int typeId = 5;

  @override
  DrawingBoardModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DrawingBoardModel(
      posX: fields[0] as double,
      posY: fields[1] as double,
      width: fields[2] as double,
      height: fields[3] as double,
      paths: (fields[4] as List?)?.cast<DrawingPath>(),
    );
  }

  @override
  void write(BinaryWriter writer, DrawingBoardModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.posX)
      ..writeByte(1)
      ..write(obj.posY)
      ..writeByte(2)
      ..write(obj.width)
      ..writeByte(3)
      ..write(obj.height)
      ..writeByte(4)
      ..write(obj.paths);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DrawingBoardModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DrawingPathAdapter extends TypeAdapter<DrawingPath> {
  @override
  final int typeId = 6;

  @override
  DrawingPath read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DrawingPath(
      points: (fields[0] as List).cast<Offset>(),
      color: fields[1] as Color,
      strokeWidth: fields[2] as double,
    );
  }

  @override
  void write(BinaryWriter writer, DrawingPath obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.points)
      ..writeByte(1)
      ..write(obj.color)
      ..writeByte(2)
      ..write(obj.strokeWidth);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DrawingPathAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
