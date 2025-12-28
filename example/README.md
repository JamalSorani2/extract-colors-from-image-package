# extract_colors_from_image example

This is a minimal example app demonstrating how to use the widgets from the `extract_colors_from_image` package.

## Run

From the package root:

```bash
flutter pub get
flutter run -t example/lib/main.dart
```

Or from inside the `example/` directory:

```bash
cd example
flutter pub get
flutter run
```

## Tabs

- Asset: Uses `AssetImageBG` to pick colors from a bundled image.
- Network: Uses `NetworkImageBG` to pick colors from a network image.
- File: Uses `FileImageBG` to pick colors from a user-chosen local image.

## Asset setup (optional)

To try the Asset tab, place an image at `example/assets/sample.jpg` and add it in `example/pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/sample.jpg
```

Then run `flutter pub get` and restart the app.
