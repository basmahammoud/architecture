// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PageDataAdapter extends TypeAdapter<PageData> {
  @override
  final int typeId = 0;

  @override
  PageData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PageData(
      elements: (fields[0] as List).cast<ElementData>(),
      backgroundColor: fields[1] as int,
    );
  }

  @override
  void write(BinaryWriter writer, PageData obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.elements)
      ..writeByte(1)
      ..write(obj.backgroundColor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PageDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ElementDataAdapter extends TypeAdapter<ElementData> {
  @override
  final int typeId = 1;

  @override
  ElementData read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ElementData(
      type: fields[0] as String,
      shape: fields[1] as ShapeModel?,
      text: fields[2] as TextModel?,
      image: fields[3] as ImageModel?,
      properties: (fields[4] as Map?)?.cast<String, dynamic>(),
      drawingBoard: fields[5] as DrawingBoardModel?,
    );
  }

  @override
  void write(BinaryWriter writer, ElementData obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.type)
      ..writeByte(1)
      ..write(obj.shape)
      ..writeByte(2)
      ..write(obj.text)
      ..writeByte(3)
      ..write(obj.image)
      ..writeByte(4)
      ..write(obj.properties)
      ..writeByte(5)
      ..write(obj.drawingBoard);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ElementDataAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
