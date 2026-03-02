import 'package:hive/hive.dart';

part 'image_data.g.dart';

@HiveType(typeId: 4)
class ImageModel extends HiveObject {
  @HiveField(0)
  late double posX;

  @HiveField(1)
  late double posY;

  @HiveField(2)
  late String imagePath;

  @HiveField(3) // جديد
  late double width;

  @HiveField(4) // جديد
  late double height;
  @HiveField(5) // جديد: نسبة العرض إلى الارتفاع الأصلية
  double? aspectRatio;

  ImageModel({
    required this.posX,
    required this.posY,
    required this.imagePath,
    this.width = 150, // قيمة افتراضية
    this.height = 150, // قيمة افتراضية
    this.aspectRatio,
  });

  Map<String, dynamic> toMap() {
    return {
      'posX': posX,
      'posY': posY,
      'imagePath': imagePath,
      'width': width, // جديد
      'height': height, // جديد
      'aspectRatio': aspectRatio
    };
  }

  factory ImageModel.fromMap(Map<String, dynamic> map) {
    return ImageModel(
        posX: map['posX'],
        posY: map['posY'],
        imagePath: map['imagePath'],
        width: map['width'] ?? 150, // جديد
        height: map['height'] ?? 150, // جديد
        aspectRatio: map['aspectRatio']);
  }
}
