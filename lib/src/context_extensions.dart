import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  /// Screen size helpers
  double get screenHeight => MediaQuery.of(this).size.height;
  double get screenWidth => MediaQuery.of(this).size.width;
  Size get screenSize => MediaQuery.of(this).size;

  /// Safe area insets
  double get topPadding => MediaQuery.of(this).padding.top;
  double get bottomPadding => MediaQuery.of(this).padding.bottom;
  double get leftPadding => MediaQuery.of(this).padding.left;
  double get rightPadding => MediaQuery.of(this).padding.right;

  /// Orientation
  Orientation get orientation => MediaQuery.of(this).orientation;
  bool get isPortrait => orientation == Orientation.portrait;
  bool get isLandscape => orientation == Orientation.landscape;

  /// Brightness / Theme
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
  bool get isLightMode => Theme.of(this).brightness == Brightness.light;

  /// Theme shortcuts
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colors => theme.colorScheme;
  IconThemeData get iconTheme => theme.iconTheme;

  /// Navigation helpers
  void pop<T extends Object?>([T? result]) => Navigator.of(this).pop(result);
  Future<T?> push<T>(Widget page) =>
      Navigator.of(this).push(MaterialPageRoute(builder: (_) => page));
  Future<T?> pushReplacement<T>(Widget page) =>
      Navigator.of(this).pushReplacement(MaterialPageRoute(builder: (_) => page));

  /// Dialogs & snackbars
  void showSnack(String message, {Duration duration = const Duration(seconds: 2)}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(content: Text(message), duration: duration),
    );
  }

  Future<T?> showAlert<T>({
    required String title,
    required String content,
    String confirmText = "OK",
    String cancelText = "Cancel",
  }) {
    return showDialog<T>(
      context: this,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(onPressed: () => Navigator.of(this).pop(), child: Text(cancelText)),
          ElevatedButton(onPressed: () => Navigator.of(this).pop(true), child: Text(confirmText)),
        ],
      ),
    );
  }

  /// Text scaling
  double get textScale => MediaQuery.of(this).textScaleFactor;

  /// Keyboard helpers
  bool get isKeyboardVisible => MediaQuery.of(this).viewInsets.bottom > 0;
  void hideKeyboard() => FocusScope.of(this).unfocus();
}
