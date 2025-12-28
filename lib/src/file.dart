import 'dart:io';

import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:async';

import 'extractor.dart';
import 'touchable_image.dart';
import 'palette_colors_card.dart';
import 'widgets/color_details_card.dart';

class FileImageBG extends StatefulWidget {
  final Color backgroundColor;

  const FileImageBG({super.key, required this.backgroundColor});

  @override
  FileImageBGState createState() => FileImageBGState();
}

class FileImageBGState extends State<FileImageBG> {
  File? filePath;
  GlobalKey imageKey = GlobalKey();
  GlobalKey paintKey = GlobalKey();
  bool useSnapshot = true;
  late GlobalKey currentKey;
  List<PaletteColor> colorsList = [];
  final StreamController<Color> stateController = StreamController<Color>();
  bool isLoading = false;
  @override
  void initState() {
    currentKey = useSnapshot ? paintKey : imageKey;
    if (filePath != null) {
      addPaletteColors();
    }
    super.initState();
  }

  File? _selectedImage;
  void _takePicture() async {
    setState(() {
      isLoading = true;
    });
    final imagePicker = ImagePicker();
    final pickedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedImage == null) {
      setState(() {
        isLoading = false;
      });

      return;
    }
    setState(() {
      colorsList = [];
      _selectedImage = File(pickedImage.path);
      filePath = _selectedImage!;
      addPaletteColors();
    });
  }

  Color? dom;
  void addPaletteColors() async {
    final result = await PaletteExtractor.fromFile(filePath!);
    colorsList = result.colors;
    dom = result.dominant;
    setState(() {
      isLoading = false;
    });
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
                  filePath == null
                      ? Container(
                          color: Colors.black,
                          height: height * 0.45,
                          width: double.maxFinite,
                          child: TextButton.icon(
                            onPressed: _takePicture,
                            label: const Text(
                              'Click to add an image',
                              style: TextStyle(color: Colors.white),
                            ),
                            icon: const Icon(
                              Icons.image,
                              color: Colors.white,
                            ),
                          ),
                        )
                      : TouchableImage(
                          paintKey: paintKey,
                          currentKey: currentKey,
                          stateController: stateController,
                          child: Image.file(
                            filePath!,
                            key: imageKey,
                            fit: BoxFit.fill,
                            height: height * 0.45,
                            width: double.maxFinite,
                          ),
                        ),
                  SizedBox(height: height * 0.01),
                  filePath != null
                      ? ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: selectedColor),
                          onPressed: _takePicture,
                          label: const Text(
                            'Select other image',
                            style: TextStyle(color: Colors.white),
                          ),
                          icon: const Icon(
                            Icons.image,
                            color: Colors.white,
                          ),
                        )
                      : const SizedBox(),
                  SizedBox(height: height * 0.01),
                  colorsList.isNotEmpty || isLoading
                      ? (isLoading
                          ? Card(
                              elevation: 7,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: selectedColor,
                                ),
                              ),
                            )
                          : PaletteColorsCard(
                              colors: colorsList,
                              height: height,
                            ))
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
