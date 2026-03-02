import 'package:hive/hive.dart';

part 'shape_data.g.dart';

@HiveType(typeId: 2)
class ShapeModel extends HiveObject {
  @HiveField(0)
  late double posX;

  @HiveField(1)
  late double posY;

  @HiveField(2)
  late double width;

  @HiveField(3)
  late double height;

  @HiveField(4)
  late int fillColor;

  @HiveField(5)
  late int borderColor;

  @HiveField(6)
  late double borderWidth;

  @HiveField(7)
  late bool fillShape;

  @HiveField(8)
  late bool isLocked;

  @HiveField(9)
  late String shapeType;

  ShapeModel({
    required this.posX,
    required this.posY,
    required this.width,
    required this.height,
    required this.fillColor,
    required this.borderColor,
    required this.borderWidth,
    required this.fillShape,
    required this.isLocked,
    required this.shapeType,
  });

  // دالة لتحويل الكائن إلى Map
  Map<String, dynamic> toMap() {
    return {
      'posX': posX,
      'posY': posY,
      'width': width,
      'height': height,
      'fillColor': fillColor,
      'borderColor': borderColor,
      'borderWidth': borderWidth,
      'fillShape': fillShape,
      'isLocked': isLocked,
      'shapeType': shapeType,
    };
  }

  // دالة لإنشاء كائن من Map
  factory ShapeModel.fromMap(Map<String, dynamic> map) {
    return ShapeModel(
      posX: map['posX'],
      posY: map['posY'],
      width: map['width'],
      height: map['height'],
      fillColor: map['fillColor'],
      borderColor: map['borderColor'],
      borderWidth: map['borderWidth'],
      fillShape: map['fillShape'],
      isLocked: map['isLocked'],
      shapeType: map['shapeType'],
    );
  }
}
