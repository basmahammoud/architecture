import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/models/designs/drawing_board_data.dart';
import '../../../data/models/designs/image_data.dart';
import '../../../data/models/designs/page_data.dart';
import '../../../data/models/designs/shape_data.dart';
import '../../../data/models/designs/text_data.dart';
import '../../widgets/designs/draggable_text_widget.dart';
import '../../widgets/designs/shapes/color_picker_dialog.dart';
import '../../widgets/designs/shapes/draggable_drawing_board.dart';
import '../../widgets/designs/shapes/draggable_image_widget.dart';
import '../../widgets/designs/shapes/draggable_shape.dart';
import '../../widgets/designs/shapes/floating_menu_buttons.dart';
import '../../widgets/designs/shapes/shape_type.dart';

class DesignCanvas extends StatefulWidget {
  final double? canvasWidth;
  final double? canvasHeight;
  final Color canvasBorderColor;
  final double canvasBorderWidth;

  const DesignCanvas({
    super.key,
    this.canvasWidth,
    this.canvasHeight,
    this.canvasBorderColor = Colors.black,
    this.canvasBorderWidth = 2,
  });

  @override
  State<DesignCanvas> createState() => _DesignCanvasState();
}

class _DesignCanvasState extends State<DesignCanvas> {
  final List<List<Widget>> _pages = [[]];
  int _currentPageIndex = 0;
  bool _isMenuOpen = false;

  final List<Color> _backgroundColors = [Colors.white];
  final ImagePicker _picker = ImagePicker();
  late Box<PageData> _pagesBox;

  @override
  void initState() {
    super.initState();
    _initHive();
  }

  Future<void> _initHive() async {
    _pagesBox = Hive.box<PageData>('pagesBox');
    await _loadPages();
  }

  void _toggleMenu() => setState(() => _isMenuOpen = !_isMenuOpen);
  Future<void> _savePages() async {
    // احفظ فقط الصفحة الحالية بدلاً من كل الصفحات
    if (_pages.isNotEmpty && _currentPageIndex < _pages.length) {
      final elements = <ElementData>[];

      for (var widget in _pages[_currentPageIndex]) {
        if (widget is DraggableShape) {
          elements.add(ElementData.shape(widget.shapeData));
        } else if (widget is DraggableEditableText) {
          elements.add(ElementData.text(widget.textData));
        } else if (widget is DraggableImageWidget) {
          elements.add(ElementData.image(widget.imageData));
        } else if (widget is DraggableDrawingBoard) {
          elements.add(ElementData.drawingBoard(widget.boardData));
        }
      }

      final pageData = PageData(
        elements: elements,
        backgroundColor: _backgroundColors[_currentPageIndex].value,
      );

      // استخدم put بدلاً من add لتحديث الصفحة الحالية فقط
      await _pagesBox.put(_currentPageIndex, pageData);
    }
  }
  // Future<void> _savePages() async {
  //   await _pagesBox.clear();
  //
  //   for (var i = 0; i < _pages.length; i++) {
  //     final elements = <ElementData>[];
  //
  //     for (var widget in _pages[i]) {
  //       if (widget is DraggableShape) {
  //         elements.add(ElementData.shape(widget.shapeData));
  //       } else if (widget is DraggableEditableText) {
  //         elements.add(ElementData.text(widget.textData));
  //       } else if (widget is DraggableImageWidget) {
  //         // هنا نقوم بحفظ مسار الصورة
  //         elements.add(ElementData.image(widget.imageData));
  //       }
  //     }
  //
  //     final pageData = PageData(
  //       elements: elements,
  //       backgroundColor: _backgroundColors[i].value,
  //     );
  //
  //     await _pagesBox.add(pageData);
  //   }
  // }

  Future<void> _loadPages() async {
    if (_pagesBox.isNotEmpty) {
      _pages.clear();
      _backgroundColors.clear();

      for (var i = 0; i < _pagesBox.length; i++) {
        final pageData = _pagesBox.getAt(i);
        if (pageData != null) {
          final pageWidgets = pageData.elements.map((element) {
            if (element.type == 'shape') {
              return DraggableShape(
                key: UniqueKey(),
                shapeType: ShapeType.values.firstWhere(
                  (e) => e.toString() == element.shape!.shapeType,
                  orElse: () => ShapeType.rectangle,
                ),
                shapeData: element.shape!,
                onDelete: () {
                  setState(() {
                    _pages[i].removeWhere((widget) =>
                        widget is DraggableShape &&
                        widget.shapeData == element.shape);
                  });
                  _savePages();
                },
                onDuplicate: () => _addShape(
                  ShapeType.values.firstWhere(
                    (e) => e.toString() == element.shape!.shapeType,
                    orElse: () => ShapeType.rectangle,
                  ),
                ),
                onLockToggle: () {
                  setState(() {
                    element.shape!.isLocked = !element.shape!.isLocked;
                  });
                  _savePages();
                },
              );
            } else if (element.type == 'text') {
              // في دالة _loadPages:
              return DraggableEditableText(
                key: UniqueKey(),
                textData: element.text!,
                onDelete: () {
                  setState(() {
                    _pages[i].removeWhere((widget) =>
                        widget is DraggableEditableText &&
                        widget.textData == element.text);
                  });
                  _savePages();
                },
                onTextUpdated: (updatedText) {
                  setState(() {
                    // تحديث خصائص النموذج مباشرة
                    element.text!.content = updatedText.content;
                    element.text!.fontSize = updatedText.fontSize;
                    element.text!.fontColor = updatedText.fontColor;
                    element.text!.fontFamily = updatedText.fontFamily;
                    element.text!.textAlign = updatedText.textAlign;
                    element.text!.isBold = updatedText.isBold;
                    element.text!.isItalic = updatedText.isItalic;
                    element.text!.isUnderline = updatedText.isUnderline;
                  });
                  _savePages();
                },
              );
              // في دالة _loadPages:
            } else if (element.type == 'image') {
              return DraggableImageWidget(
                key: UniqueKey(),
                imageFile: File(element.image!.imagePath),
                onDelete: () {
                  setState(() {
                    _pages[i].removeWhere((widget) =>
                        widget is DraggableImageWidget &&
                        widget.imageData == element.image);
                  });
                  _savePages();
                },
                imageData: element.image!,
                onPositionChanged: _savePages,
                onSizeChanged: _savePages,
              );
            } // في دالة _loadPages:
            else if (element.type == 'drawing_board') {
              return DraggableDrawingBoard(
                key: UniqueKey(),
                boardData: element.drawingBoard!,
                onDelete: () {
                  setState(() {
                    _pages[i].removeWhere((w) =>
                        w is DraggableDrawingBoard &&
                        w.boardData == element.drawingBoard);
                  });
                  _savePages();
                },
                onUpdate: _savePages,
              );
            } else {
              return const SizedBox();
            }
          }).toList();

          _pages.add(pageWidgets.whereType<Widget>().toList());
          _backgroundColors.add(Color(pageData.backgroundColor));
        }
      }

      setState(() {});
    }
  }

  void _addDuplicateElement(Widget Function(Key key) builder) {
    final elementKey = UniqueKey();
    setState(() {
      _pages[_currentPageIndex].add(builder(elementKey));
    });
    _savePages();
  }

  void _addImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final imageFile = File(pickedFile.path);
      final image = Image.file(imageFile);
      final completer = Completer<ImageInfo>();

      image.image.resolve(ImageConfiguration()).addListener(
          ImageStreamListener((info, _) => completer.complete(info)));

      final imageInfo = await completer.future;
      final aspectRatio = imageInfo.image.width / imageInfo.image.height;

      final elementKey = UniqueKey();
      final imageModel = ImageModel(
        posX: 50,
        posY: 50,
        imagePath: pickedFile.path,
        width: 150,
        height: 150 / aspectRatio,
        aspectRatio: aspectRatio,
      );

      setState(() {
        _pages[_currentPageIndex].add(
          DraggableImageWidget(
            key: elementKey,
            imageFile: imageFile,
            onDelete: () {
              setState(() {
                _pages[_currentPageIndex]
                    .removeWhere((e) => e.key == elementKey);
              });
              _savePages();
            },
            imageData: imageModel,
            onPositionChanged: _savePages,
            onSizeChanged: _savePages,
          ),
        );
      });
      _savePages();
    }
  }

  void _addShape(ShapeType shapeType) {
    _addDuplicateElement((key) {
      final shapeData = ShapeModel(
        posX: 20,
        posY: 20,
        width: 100,
        height: 100,
        fillColor: Colors.blue.value,
        borderColor: Colors.black.value,
        borderWidth: 2,
        fillShape: true,
        isLocked: false,
        shapeType: shapeType.toString(),
      );

      return DraggableShape(
        key: key,
        shapeType: shapeType,
        shapeData: shapeData,
        onDelete: () {
          setState(() {
            _pages[_currentPageIndex].removeWhere((e) => e.key == key);
          });
          _savePages();
        },
        onDuplicate: () => _addShape(shapeType),
        onLockToggle: () {
          setState(() {
            shapeData.isLocked = !shapeData.isLocked;
          });
          _savePages();
        },
      );
    });
  }

  void _addPen() {
    final boardData = DrawingBoardModel();
    final elementKey = UniqueKey();

    setState(() {
      _pages[_currentPageIndex].add(
        DraggableDrawingBoard(
          key: elementKey,
          boardData: boardData,
          onDelete: () {
            setState(() {
              _pages[_currentPageIndex].removeWhere((e) => e.key == elementKey);
            });
            _savePages();
          },
          onUpdate: _savePages,
        ),
      );
    });
    _savePages();
  }
  // void _addPen() {
  //   final elementKey = UniqueKey();
  //   setState(() {
  //     _pages[_currentPageIndex].add(
  //       DraggableDrawingBoard(
  //         key: elementKey,
  //         onDelete: () {
  //           setState(() {
  //             _pages[_currentPageIndex].removeWhere((e) => e.key == elementKey);
  //           });
  //           _savePages();
  //         },
  //       ),
  //     );
  //   });
  //   _savePages();
  // }

  void _addText() {
    _addDuplicateElement((key) {
      var textModel = TextModel(
        posX: 50,
        posY: 50,
        content: 'نص جديد',
        fontSize: 22,
        fontColor: Colors.black.value,
        fontFamily: 'Arial',
        textAlign: 'center',
        isBold: false,
        isItalic: false,
        isUnderline: false,
      );

      // في دالة _addText:
      return DraggableEditableText(
        key: key,
        textData: textModel,
        onDelete: () {
          setState(() {
            _pages[_currentPageIndex].removeWhere((e) => e.key == key);
          });
          _savePages();
        },
        onTextUpdated: (updatedText) {
          setState(() {
            // تحديث خصائص النموذج بدلاً من تعيينه كاملاً
            textModel.content = updatedText.content;
            textModel.fontSize = updatedText.fontSize;
            textModel.fontColor = updatedText.fontColor;
            textModel.fontFamily = updatedText.fontFamily;
            textModel.textAlign = updatedText.textAlign;
            textModel.isBold = updatedText.isBold;
            textModel.isItalic = updatedText.isItalic;
            textModel.isUnderline = updatedText.isUnderline;
          });
          _savePages();
        },
      );
    });
  }

  void _addNewPage() {
    setState(() {
      _pages.add([]);
      _backgroundColors.add(Colors.white);
      _currentPageIndex = _pages.length - 1;
    });
    _savePages();
  }

  void _deleteCurrentPage() {
    if (_pages.length > 1) {
      setState(() {
        _pages.removeAt(_currentPageIndex);
        _backgroundColors.removeAt(_currentPageIndex);
        _currentPageIndex = _pages.length - 1;
      });
      _savePages();
    }
  }

  void _changeBackgroundColor() async {
    final selectedColor = await showDialog<Color>(
      context: context,
      builder: (context) =>
          ColorPickerDialog(initialColor: _backgroundColors[_currentPageIndex]),
    );
    if (selectedColor != null) {
      setState(() {
        _backgroundColors[_currentPageIndex] = selectedColor;
      });
      _savePages();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("بيئة التصميم"),
        actions: [
          IconButton(
              icon: const Icon(Icons.color_lens),
              onPressed: _changeBackgroundColor),
          IconButton(icon: const Icon(Icons.add), onPressed: _addNewPage),
          IconButton(
              icon: const Icon(Icons.delete), onPressed: _deleteCurrentPage),
          IconButton(icon: const Icon(Icons.save), onPressed: _savePages),
        ],
      ),
      floatingActionButton: FloatingMenuButtons(
        isMenuOpen: _isMenuOpen,
        toggleMenu: _toggleMenu,
        addText: _addText,
        addShape: _addShape,
        addPen: _addPen,
        addImage: _addImage,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: widget.canvasWidth ?? 400.w,
                    height: widget.canvasHeight ?? 700.h,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: _backgroundColors[_currentPageIndex],
                      border: Border.all(
                        color: widget.canvasBorderColor,
                        width: widget.canvasBorderWidth,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Stack(children: _pages[_currentPageIndex]),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _pages.asMap().entries.map((entry) {
              final index = entry.key;
              return GestureDetector(
                onTap: () => setState(() => _currentPageIndex = index),
                child: Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentPageIndex == index ? Colors.blue : Colors.grey,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
