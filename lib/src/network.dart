import 'package:flutter/material.dart';

import 'package:palette_generator/palette_generator.dart';

import 'dart:async';

import 'extractor.dart';
import 'touchable_image.dart';
import 'palette_colors_card.dart';
import 'widgets/color_details_card.dart';

class NetworkImageBG extends StatefulWidget {
  final String networkpath;
  final Color backgroundColor;
  const NetworkImageBG(
      {Key? key, required this.networkpath, required this.backgroundColor})
      : super(key: key);
  @override
  NetworkImageBGState createState() => NetworkImageBGState();
}

class NetworkImageBGState extends State<NetworkImageBG> {
  GlobalKey imageKey = GlobalKey();
  GlobalKey paintKey = GlobalKey();
  bool useSnapshot = true;
  late GlobalKey currentKey;
  List<PaletteColor> colorsList = [];
  final StreamController<Color> stateController = StreamController<Color>();
  @override
  void initState() {
    currentKey = useSnapshot ? paintKey : imageKey;
    addPaletteColors();
    super.initState();
  }

  Color? dom;
  void addPaletteColors() async {
    final result = await PaletteExtractor.fromProvider(
      NetworkImage(widget.networkpath),
    );
    colorsList = result.colors;
    dom = result.dominant;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: StreamBuilder(
            stream: stateController.stream,
            builder: (buildContext, snapshot) {
              Color selectedColor = snapshot.data ?? dom ?? Colors.black;
              return Column(
                children: [
                  TouchableImage(
                    paintKey: paintKey,
                    currentKey: currentKey,
                    stateController: stateController,
                    child: Image.network(
                      widget.networkpath,
                      key: imageKey,
                      fit: BoxFit.fill,
                      height: height * 0.51,
                      width: double.maxFinite,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  colorsList.isNotEmpty
                      ? PaletteColorsCard(colors: colorsList, height: height)
                      : const SizedBox(),
                  SizedBox(height: height * 0.01),
                  ColorDetailsCard(
                    selectedColor: selectedColor,
                    height: height,
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
