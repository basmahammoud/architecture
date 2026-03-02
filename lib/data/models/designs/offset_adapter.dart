import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'offset_adapter.g.dart';

@HiveType(typeId: 7)
class OffsetAdapter extends TypeAdapter<Offset> {
  @override
  final int typeId = 7;

  @override
  Offset read(BinaryReader reader) {
    return Offset(reader.readDouble(), reader.readDouble());
  }

  @override
  void write(BinaryWriter writer, Offset obj) {
    writer.writeDouble(obj.dx);
    writer.writeDouble(obj.dy);
  }
}
