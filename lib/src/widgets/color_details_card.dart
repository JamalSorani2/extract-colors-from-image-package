import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';

class ColorDetailsCard extends StatelessWidget {
  final Color selectedColor;
  final double height;

  const ColorDetailsCard({
    super.key,
    required this.selectedColor,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          SizedBox(height: height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CircleAvatar(
                backgroundColor: selectedColor,
                radius: 20,
              ),
              Container(
                height: height * 0.05,
                width: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black38),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('   HEX COLOR:  $selectedColor'),
                    IconButton(
                      onPressed: () {
                        FlutterClipboard.copy('$selectedColor');
                      },
                      icon: const Icon(
                        Icons.copy,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Divider(height: height * 0.025),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(height: 35, width: 35, color: selectedColor),
              Container(
                height: height * 0.05,
                width: 300,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black38),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '   RGB COLOR:  rgb( ${selectedColor.r} , ${selectedColor.g} , ${selectedColor.b} )',
                    ),
                    IconButton(
                      onPressed: () {
                        FlutterClipboard.copy(
                            '( ${selectedColor.r} , ${selectedColor.g} , ${selectedColor.b} )');
                      },
                      icon: const Icon(
                        Icons.copy,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}
