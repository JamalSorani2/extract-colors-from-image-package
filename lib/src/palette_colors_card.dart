import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'widgets/palette_color_item.dart';

class PaletteColorsCard extends StatelessWidget {
  final List<PaletteColor> colors;
  final double height;
  final String title;

  const PaletteColorsCard({
    super.key,
    required this.colors,
    required this.height,
    this.title = 'Palette colors:',
  });

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) return const SizedBox();
    return Card(
      elevation: 7,
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 10, height: height * 0.08),
              Text(
                title,
                textAlign: TextAlign.left,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(
            width: colors.length * 30,
            height: height * 0.17,
            child: Center(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: colors.length,
                itemBuilder: (context, index) => PaletteColorItem(
                  color: colors[index].color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
