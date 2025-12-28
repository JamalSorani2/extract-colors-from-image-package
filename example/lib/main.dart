import 'package:extract_colors_from_image/extract_colors_from_image.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Extract Colors Example',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      // To try this tab, add an image at example/assets/sample.jpg and
      // uncomment the assets section in example/pubspec.yaml
      const _AssetTab(),
      const _NetworkTab(),
      const _FileTab(),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Extract Colors Example')),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.image), label: 'Asset'),
          NavigationDestination(icon: Icon(Icons.public), label: 'Network'),
          NavigationDestination(icon: Icon(Icons.folder), label: 'File'),
        ],
      ),
    );
  }
}

class _AssetTab extends StatelessWidget {
  const _AssetTab();

  @override
  Widget build(BuildContext context) {
    return const AssetImageBG(
      assetPath: 'assets/sample.jpg',
      backgroundColor: Colors.white,
    );
  }
}

class _NetworkTab extends StatelessWidget {
  const _NetworkTab();

  @override
  Widget build(BuildContext context) {
    return const NetworkImageBG(
      networkpath: 'https://picsum.photos/800/500',
      backgroundColor: Colors.white,
    );
  }
}

class _FileTab extends StatelessWidget {
  const _FileTab();

  @override
  Widget build(BuildContext context) {
    return const FileImageBG(
      backgroundColor: Colors.white,
    );
  }
}
