// Source - https://stackoverflow.com/a/66054427
// Posted by Thierry, modified by community. See post 'Timeline' for change history
// Retrieved 2025-12-17, License - CC BY-SA 4.0

import 'dart:ui';

import 'package:flutter/material.dart';

class StatefulDragArea extends StatefulWidget {
  final Widget child;

  const StatefulDragArea({required this.child});

  @override
  _DragAreaStateStateful createState() => _DragAreaStateStateful();
}

class _DragAreaStateStateful extends State<StatefulDragArea> {
  Offset position = Offset(100, 100);
  double prevScale = 1;
  double scale = 1;

  void updatePosition(Offset newPosition) =>
      setState(() => position = newPosition);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(child: Container(color: Colors.transparent)),
        Positioned(
          left: position.dx,
          top: position.dy,
          child: Draggable(
            hitTestBehavior: HitTestBehavior.translucent,
            maxSimultaneousDrags: 1,
            feedback: widget.child,
            childWhenDragging: Opacity(opacity: .3, child: widget.child),
            onDragEnd: (details) => updatePosition(details.offset),
            child: Transform.scale(scale: scale, child: widget.child),
          ),
        ),
      ],
    );
  }
}
