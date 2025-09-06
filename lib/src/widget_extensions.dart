import 'package:flutter/material.dart';

extension WidgetExtensions on Widget {
  /// Centers the widget.
  Widget get center => Center(child: this);

  /// Wraps with Expanded.
  Widget get expanded => Expanded(child: this);

  /// Wraps with Flexible.
  Widget flexible({int flex = 1, FlexFit fit = FlexFit.loose}) =>
      Flexible(flex: flex, fit: fit, child: this);

  /// Adds padding on all sides.
  Widget paddingAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);

  /// Adds symmetric padding.
  Widget paddingSym({double h = 0, double v = 0}) =>
      Padding(padding: EdgeInsets.symmetric(horizontal: h, vertical: v), child: this);

  /// Adds custom padding.
  Widget paddingOnly({double l = 0, double t = 0, double r = 0, double b = 0}) =>
      Padding(padding: EdgeInsets.only(left: l, top: t, right: r, bottom: b), child: this);

  /// Adds margin using Container.
  Widget marginAll(double value) =>
      Container(margin: EdgeInsets.all(value), child: this);

  Widget marginSym({double h = 0, double v = 0}) =>
      Container(margin: EdgeInsets.symmetric(horizontal: h, vertical: v), child: this);

  Widget marginOnly({double l = 0, double t = 0, double r = 0, double b = 0}) =>
      Container(margin: EdgeInsets.only(left: l, top: t, right: r, bottom: b), child: this);

  /// Wraps with SizedBox (fixed width/height).
  Widget sized({double? w, double? h}) =>
      SizedBox(width: w, height: h, child: this);

  /// Adds background color.
  Widget background(Color color) =>
      Container(color: color, child: this);

  /// Adds rounded corners with background color.
  Widget withBorderRadius({double radius = 8, Color color = Colors.transparent}) =>
      Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: this,
      );

  /// Adds border.
  Widget withBorder({
    double width = 1,
    Color color = Colors.black,
    double radius = 0,
  }) =>
      Container(
        decoration: BoxDecoration(
          border: Border.all(color: color, width: width),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: this,
      );

  /// Wrap with Align.
  Widget align(Alignment alignment) => Align(alignment: alignment, child: this);

  /// Wrap with Opacity.
  Widget opacity(double value) => Opacity(opacity: value, child: this);

  /// Wrap with FittedBox.
  Widget get fitted => FittedBox(child: this);

  /// Wrap with Card.
  Widget toCard({
    Color? color,
    double? elevation,
    EdgeInsetsGeometry? margin,
    ShapeBorder? shape,
  }) =>
      Card(
        color: color,
        elevation: elevation,
        margin: margin,
        shape: shape,
        child: this,
      );

  /// Make widget scrollable (SingleChildScrollView).
  Widget get scrollable => SingleChildScrollView(child: this);
}

extension MoreWidgetExtensions on Widget {
  /// Wrap with GestureDetector (onTap).
  Widget onTap(VoidCallback onTap) =>
      GestureDetector(onTap: onTap, child: this);

  /// Wrap with Tooltip.
  Widget withTooltip(String message) =>
      Tooltip(message: message, child: this);

  /// Add Hero animation.
  Widget hero(String tag) =>
      Hero(tag: tag, child: this);

  /// Add ClipRRect with radius.
  Widget clipRRect([double radius = 12]) =>
      ClipRRect(borderRadius: BorderRadius.circular(radius), child: this);

  /// Add shadow using Material.
  Widget withShadow({
    double elevation = 4,
    Color shadowColor = Colors.black26,
    BorderRadiusGeometry? borderRadius,
  }) =>
      Material(
        elevation: elevation,
        shadowColor: shadowColor,
        borderRadius: borderRadius,
        child: this,
      );

  /// Wrap in Visibility.
  Widget visible(bool isVisible, {Widget? replacement}) =>
      Visibility(visible: isVisible, replacement: replacement ?? SizedBox.shrink(), child: this);

  /// Add safe area wrapper.
  Widget get safeArea => SafeArea(child: this);

  /// Add InkWell with ripple effect.
  Widget inkTap(VoidCallback? onTap, {BorderRadius? radius}) =>
      InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: this,
      );

  /// Animate widget fade in.
  Widget fadeIn({Duration duration = const Duration(milliseconds: 300)}) =>
      AnimatedOpacity(
        duration: duration,
        opacity: 1.0,
        child: this,
      );

  /// Add aspect ratio.
  Widget aspect(double ratio) => AspectRatio(aspectRatio: ratio, child: this);

  /// Make widget scrollable horizontally.
  Widget get scrollX => SingleChildScrollView(scrollDirection: Axis.horizontal, child: this);

  /// Make widget scrollable vertically.
  Widget get scrollY => SingleChildScrollView(scrollDirection: Axis.vertical, child: this);

  /// Add Rotation.
  Widget rotate(double angle) => Transform.rotate(angle: angle, child: this);

  /// Add Scale.
  Widget scale(double factor) => Transform.scale(scale: factor, child: this);

  /// Wrap with Expanded and give flex.
  Widget expandedFlex(int flex) => Expanded(flex: flex, child: this);
}
extension GapExtensions on num {
  /// Horizontal space
  Widget get hGap => SizedBox(width: toDouble());

  /// Vertical space
  Widget get vGap => SizedBox(height: toDouble());
}
