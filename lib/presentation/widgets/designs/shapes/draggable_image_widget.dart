import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../data/models/designs/image_data.dart';

class DraggableImageWidget extends StatefulWidget {
  final File imageFile;
  final VoidCallback onDelete;
  final ImageModel imageData;
  final VoidCallback? onPositionChanged;
  final VoidCallback? onSizeChanged;

  const DraggableImageWidget({
    super.key,
    required this.imageFile,
    required this.onDelete,
    required this.imageData,
    this.onPositionChanged,
    this.onSizeChanged,
  });

  @override
  State<DraggableImageWidget> createState() => _DraggableImageWidgetState();
}

class _DraggableImageWidgetState extends State<DraggableImageWidget> {
  bool showControls = false;
  Offset _resizeStartPoint = Offset.zero;
  Size _resizeStartSize = Size.zero;
  bool _isResizing = false;

  @override
  void initState() {
    super.initState();
    // حفظ نسبة العرض إلى الارتفاع الأصلية عند التحميل
    if (widget.imageData.aspectRatio == null) {
      _loadImageAspectRatio();
    }
  }

  Future<void> _loadImageAspectRatio() async {
    final image = Image.file(widget.imageFile);
    final completer = Completer<ImageInfo>();
    image.image.resolve(ImageConfiguration()).addListener(
        ImageStreamListener((info, _) => completer.complete(info)));
    final imageInfo = await completer.future;

    setState(() {
      widget.imageData.aspectRatio =
          imageInfo.image.width / imageInfo.image.height;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.imageData.posX,
      top: widget.imageData.posY,
      child: GestureDetector(
        onTap: () {
          setState(() => showControls = !showControls);
        },
        onPanUpdate: (details) {
          if (!_isResizing) {
            setState(() {
              widget.imageData.posX += details.delta.dx;
              widget.imageData.posY += details.delta.dy;
            });
            widget.onPositionChanged?.call();
          }
        },
        child: Stack(
          children: [
            Image.file(
              widget.imageFile,
              width: widget.imageData.width,
              height: widget.imageData.height,
              fit: BoxFit.contain,
              cacheWidth: widget.imageData.width.toInt(),
              cacheHeight: widget.imageData.height.toInt(),
            ),
            if (showControls) ...[
              // مقبض تغيير الحجم في الزاوية السفلية اليمنى
              Positioned(
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  onPanStart: (details) {
                    _resizeStartPoint = details.globalPosition;
                    _resizeStartSize =
                        Size(widget.imageData.width, widget.imageData.height);
                    _isResizing = true;
                  },
                  onPanUpdate: (details) {
                    final delta = details.globalPosition - _resizeStartPoint;
                    final newWidth = _resizeStartSize.width + delta.dx;

                    setState(() {
                      widget.imageData.width = newWidth.clamp(50, 500);

                      // الحفاظ على نسبة العرض إلى الارتفاع إذا كان مضغوطًا زر Shift
                      if (widget.imageData.aspectRatio != null) {
                        widget.imageData.height = widget.imageData.width /
                            widget.imageData.aspectRatio!;
                      } else {
                        widget.imageData.height =
                            _resizeStartSize.height + delta.dy;
                      }
                    });

                    widget.onSizeChanged?.call();
                  },
                  onPanEnd: (_) => _isResizing = false,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      border: Border.all(color: Colors.white, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // أيقونة الحذف
              Positioned(
                right: 0,
                top: 0,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.red, size: 20),
                  onPressed: widget.onDelete,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
