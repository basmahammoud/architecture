import 'package:hive/hive.dart';
import 'package:untitled20/data/models/designs/text_data.dart';

import 'drawing_board_data.dart';
import 'image_data.dart';
import 'shape_data.dart';

part 'page_data.g.dart';

@HiveType(typeId: 0)
class PageData extends HiveObject {
  @HiveField(0)
  List<ElementData> elements;

  @HiveField(1)
  int backgroundColor;

  PageData({required this.elements, required this.backgroundColor});
}

@HiveType(typeId: 1)
class ElementData extends HiveObject {
  @HiveField(0)
  String type; // 'shape', 'text', 'image'

  @HiveField(1)
  ShapeModel? shape;

  @HiveField(2)
  TextModel? text;

  @HiveField(3)
  ImageModel? image; // إضافة عنصر الصورة

  @HiveField(4)
  Map<String, dynamic>? properties;

  @HiveField(5)
  DrawingBoardModel? drawingBoard;

  ElementData({
    required this.type,
    this.shape,
    this.text,
    this.image, // إضافة عنصر الصورة
    this.properties,
    this.drawingBoard,
  });

  // factory لعنصر شكل
  factory ElementData.shape(ShapeModel shape) {
    return ElementData(type: 'shape', shape: shape);
  }

  // factory لعنصر نص
  factory ElementData.text(TextModel text) {
    return ElementData(type: 'text', text: text);
  }

  // factory لعنصر صورة
  factory ElementData.image(ImageModel image) {
    return ElementData(type: 'image', image: image);
  }

  // أضف factory method جديد
  factory ElementData.drawingBoard(DrawingBoardModel board) {
    return ElementData(type: 'drawing_board', drawingBoard: board);
  }
}
