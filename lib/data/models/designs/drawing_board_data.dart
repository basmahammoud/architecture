import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'drawing_board_data.g.dart';

@HiveType(typeId: 5)
class DrawingBoardModel extends HiveObject {
  @HiveField(0)
  double posX;

  @HiveField(1)
  double posY;

  @HiveField(2)
  double width;

  @HiveField(3)
  double height;

  @HiveField(4)
  List<DrawingPath> paths;

  DrawingBoardModel({
    this.posX = 50,
    this.posY = 50,
    this.width = 345,
    this.height = 600,
    List<DrawingPath>? paths,
  }) : paths = paths ?? [];

  Map<String, dynamic> toMap() {
    return {
      'posX': posX,
      'posY': posY,
      'width': width,
      'height': height,
      'paths': paths.map((path) => path.toMap()).toList(),
    };
  }

  factory DrawingBoardModel.fromMap(Map<String, dynamic> map) {
    return DrawingBoardModel(
      posX: map['posX'] ?? 50,
      posY: map['posY'] ?? 50,
      width: map['width'] ?? 345,
      height: map['height'] ?? 600,
      paths: (map['paths'] as List?)
              ?.map((e) => DrawingPath.fromMap(e))
              .toList() ??
          [],
    );
  }
}

@HiveType(typeId: 6)
class DrawingPath {
  @HiveField(0)
  final List<Offset> points;

  @HiveField(1)
  final Color color;

  @HiveField(2)
  final double strokeWidth;

  DrawingPath({
    required this.points,
    this.color = Colors.black,
    this.strokeWidth = 3.0,
  });

  Map<String, dynamic> toMap() {
    return {
      'points': points.map((p) => {'dx': p.dx, 'dy': p.dy}).toList(),
      'color': color.value,
      'strokeWidth': strokeWidth,
    };
  }

  factory DrawingPath.fromMap(Map<String, dynamic> map) {
    return DrawingPath(
      points:
          (map['points'] as List).map((p) => Offset(p['dx'], p['dy'])).toList(),
      color: Color(map['color']),
      strokeWidth: map['strokeWidth'] ?? 3.0,
    );
  }
}
