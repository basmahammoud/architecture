// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shape_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ShapeModelAdapter extends TypeAdapter<ShapeModel> {
  @override
  final int typeId = 2;

  @override
  ShapeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ShapeModel(
      posX: fields[0] as double,
      posY: fields[1] as double,
      width: fields[2] as double,
      height: fields[3] as double,
      fillColor: fields[4] as int,
      borderColor: fields[5] as int,
      borderWidth: fields[6] as double,
      fillShape: fields[7] as bool,
      isLocked: fields[8] as bool,
      shapeType: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ShapeModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.posX)
      ..writeByte(1)
      ..write(obj.posY)
      ..writeByte(2)
      ..write(obj.width)
      ..writeByte(3)
      ..write(obj.height)
      ..writeByte(4)
      ..write(obj.fillColor)
      ..writeByte(5)
      ..write(obj.borderColor)
      ..writeByte(6)
      ..write(obj.borderWidth)
      ..writeByte(7)
      ..write(obj.fillShape)
      ..writeByte(8)
      ..write(obj.isLocked)
      ..writeByte(9)
      ..write(obj.shapeType);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ShapeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
