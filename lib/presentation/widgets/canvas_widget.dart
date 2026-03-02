import 'package:flutter/material.dart';

class CanvasWidget extends StatelessWidget {
  final List<Widget> children;

  const CanvasWidget({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[300],
      child: Stack(
        children: children,
      ),
    );
  }
}
