import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';

class PaletteColorItem extends StatefulWidget {
  const PaletteColorItem({super.key, required this.color});
  final Color color;
  @override
  State<PaletteColorItem> createState() => _PaletteColorItemState();
}

class _PaletteColorItemState extends State<PaletteColorItem> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(10),
            ),
            height: 60,
            width: 30,
          ),
          IconButton(
            style: IconButton.styleFrom(
              padding: const EdgeInsets.all(0),
            ),
            onPressed: () {
              FlutterClipboard.copy('${widget.color}');
            },
            icon: const Icon(
              Icons.copy,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
