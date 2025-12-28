import 'dart:async';

import 'package:flutter/material.dart';
import 'services/color_detection.dart';

class TouchableImage extends StatelessWidget {
  final GlobalKey paintKey;
  final GlobalKey currentKey;
  final StreamController<Color> stateController;
  final Widget child;

  const TouchableImage({
    super.key,
    required this.paintKey,
    required this.currentKey,
    required this.stateController,
    required this.child,
  });

  void _handlePan(Offset globalPosition) {
    ColorDetection(
      currentKey: currentKey,
      paintKey: paintKey,
      stateController: stateController,
    ).searchPixel(globalPosition);
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: paintKey,
      child: GestureDetector(
        onPanDown: (details) => _handlePan(details.globalPosition),
        onPanUpdate: (details) => _handlePan(details.globalPosition),
        child: child,
      ),
    );
  }
}
