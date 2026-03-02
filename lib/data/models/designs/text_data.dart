import 'package:hive/hive.dart';

part 'text_data.g.dart';

@HiveType(typeId: 3)
class TextModel extends HiveObject {
  @HiveField(0)
  late double posX;

  @HiveField(1)
  late double posY;

  @HiveField(2)
  late String content;

  @HiveField(3)
  late double fontSize;

  @HiveField(4)
  late int fontColor;

  @HiveField(5)
  late String fontFamily;

  @HiveField(6)
  late String textAlign; // 'right' | 'center' | 'left'

  @HiveField(7)
  late bool isBold;

  @HiveField(8)
  late bool isItalic;

  @HiveField(9)
  late bool isUnderline;

  TextModel({
    required this.posX,
    required this.posY,
    required this.content,
    required this.fontSize,
    required this.fontColor,
    required this.fontFamily,
    required this.textAlign,
    required this.isBold,
    required this.isItalic,
    required this.isUnderline,
  });

  // toMap
  Map<String, dynamic> toMap() {
    return {
      'posX': posX,
      'posY': posY,
      'content': content,
      'fontSize': fontSize,
      'fontColor': fontColor,
      'fontFamily': fontFamily,
      'textAlign': textAlign,
      'isBold': isBold,
      'isItalic': isItalic,
      'isUnderline': isUnderline,
    };
  }

  // fromMap
  factory TextModel.fromMap(Map<String, dynamic> map) {
    return TextModel(
      posX: map['posX'],
      posY: map['posY'],
      content: map['content'],
      fontSize: map['fontSize'],
      fontColor: map['fontColor'],
      fontFamily: map['fontFamily'],
      textAlign: map['textAlign'],
      isBold: map['isBold'],
      isItalic: map['isItalic'],
      isUnderline: map['isUnderline'],
    );
  }
}
