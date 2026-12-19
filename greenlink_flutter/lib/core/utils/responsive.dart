import 'package:flutter/material.dart';

/// Viewport breakpoints for GreenLink's responsive layout system.
enum ScreenSize {
  mobile,
  tablet,
  desktop,
}

/// Responsive layout utilities for adapting UI across mobile, tablet, and desktop.
abstract final class Responsive {
  static const double mobileMaxWidth = 599;
  static const double tabletMaxWidth = 1023;
  static const double maxContentWidth = 1280;

  /// Returns the [ScreenSize] for the current [MediaQuery] width.
  static ScreenSize of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width <= mobileMaxWidth) return ScreenSize.mobile;
    if (width <= tabletMaxWidth) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSize.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ScreenSize.tablet;

  static bool isDesktop(BuildContext context) =>
      of(context) == ScreenSize.desktop;

  /// Selects a value based on the active [ScreenSize].
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    return switch (of(context)) {
      ScreenSize.mobile => mobile,
      ScreenSize.tablet => tablet ?? desktop,
      ScreenSize.desktop => desktop,
    };
  }

  /// Standard horizontal page gutter for the current viewport.
  static double horizontalPadding(BuildContext context) {
    return value<double>(
      context,
      mobile: 20,
      tablet: 36,
      desktop: 56,
    );
  }
}

/// Constrains content to [maxWidth] with responsive horizontal padding.
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = Responsive.maxContentWidth,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final horizontal = Responsive.horizontalPadding(context);
    final effectivePadding =
        padding ?? EdgeInsets.symmetric(horizontal: horizontal);

    Widget content = Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: effectivePadding,
          child: child,
        ),
      ),
    );

    if (backgroundColor != null) {
      content = ColoredBox(
        color: backgroundColor!,
        child: content,
      );
    }

    return content;
  }
}

