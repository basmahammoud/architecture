import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'color_adapter.g.dart';

@HiveType(typeId: 8)
class ColorAdapter extends TypeAdapter<Color> {
  @override
  final typeId = 8;

  @override
  Color read(BinaryReader reader) {
    final colorValue = reader.readInt();
    return Color(colorValue);
  }

  @override
  void write(BinaryWriter writer, Color obj) {
    writer.writeInt(obj.value);
  }
}
