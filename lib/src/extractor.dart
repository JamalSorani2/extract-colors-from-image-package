import 'dart:io';

import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';

class PaletteExtractionResult {
  final List<PaletteColor> colors;
  final Color? dominant;

  const PaletteExtractionResult({required this.colors, required this.dominant});
}

class PaletteExtractor {
  const PaletteExtractor._();

  static Future<PaletteExtractionResult> fromProvider(
    ImageProvider provider, {
    Size size = const Size(200, 200),
  }) async {
    final PaletteGenerator pg = await PaletteGenerator.fromImageProvider(
      provider,
      size: size,
    );

    final List<PaletteColor> list = [];
    if (pg.darkMutedColor != null) list.add(pg.darkMutedColor!);
    if (pg.darkVibrantColor != null) list.add(pg.darkVibrantColor!);
    if (pg.dominantColor != null) list.add(pg.dominantColor!);
    if (pg.lightMutedColor != null) list.add(pg.lightMutedColor!);
    if (pg.lightVibrantColor != null) list.add(pg.lightVibrantColor!);
    if (pg.mutedColor != null) list.add(pg.mutedColor!);
    if (pg.vibrantColor != null) list.add(pg.vibrantColor!);

    return PaletteExtractionResult(
      colors: list,
      dominant: pg.dominantColor?.color,
    );
  }

  static Future<PaletteExtractionResult> fromAsset(
    String assetPath, {
    Size size = const Size(200, 200),
  }) {
    return fromProvider(AssetImage(assetPath), size: size);
  }

  static Future<PaletteExtractionResult> fromFile(
    File file, {
    Size size = const Size(200, 200),
  }) {
    return fromProvider(FileImage(file), size: size);
  }
}
