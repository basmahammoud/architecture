// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_data.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TextModelAdapter extends TypeAdapter<TextModel> {
  @override
  final int typeId = 3;

  @override
  TextModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TextModel(
      posX: fields[0] as double,
      posY: fields[1] as double,
      content: fields[2] as String,
      fontSize: fields[3] as double,
      fontColor: fields[4] as int,
      fontFamily: fields[5] as String,
      textAlign: fields[6] as String,
      isBold: fields[7] as bool,
      isItalic: fields[8] as bool,
      isUnderline: fields[9] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, TextModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.posX)
      ..writeByte(1)
      ..write(obj.posY)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.fontSize)
      ..writeByte(4)
      ..write(obj.fontColor)
      ..writeByte(5)
      ..write(obj.fontFamily)
      ..writeByte(6)
      ..write(obj.textAlign)
      ..writeByte(7)
      ..write(obj.isBold)
      ..writeByte(8)
      ..write(obj.isItalic)
      ..writeByte(9)
      ..write(obj.isUnderline);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TextModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
