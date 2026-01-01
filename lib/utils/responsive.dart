import 'package:flutter/material.dart';

/// Responsive layout helper for detecting device type and screen size
class ResponsiveHelper {
  /// Breakpoints for responsive design
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1200;

  /// Desktop minimum width
  static const double desktopMinWidth = 1200;

  /// Get device type based on screen width
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < mobileMaxWidth) {
      return DeviceType.mobile;
    } else if (width < tabletMaxWidth) {
      return DeviceType.tablet;
    } else {
      return DeviceType.desktop;
    }
  }

  /// Check if current device is mobile
  static bool isMobile(BuildContext context) {
    return getDeviceType(context) == DeviceType.mobile;
  }

  /// Check if current device is tablet
  static bool isTablet(BuildContext context) {
    return getDeviceType(context) == DeviceType.tablet;
  }

  /// Check if current device is desktop
  static bool isDesktop(BuildContext context) {
    return getDeviceType(context) == DeviceType.desktop;
  }

  /// Get responsive value based on device type
  static T getResponsiveValue<T>(
    BuildContext context, {
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    final deviceType = getDeviceType(context);
    switch (deviceType) {
      case DeviceType.mobile:
        return mobile;
      case DeviceType.tablet:
        return tablet;
      case DeviceType.desktop:
        return desktop;
    }
  }

  /// Get responsive padding
  static EdgeInsets getResponsivePadding(BuildContext context) {
    return getResponsiveValue(
      context,
      mobile: const EdgeInsets.all(12),
      tablet: const EdgeInsets.all(16),
      desktop: const EdgeInsets.all(24),
    );
  }

  /// Get responsive font size for headings
  static double getHeadingSize(BuildContext context) {
    return getResponsiveValue(context, mobile: 24, tablet: 28, desktop: 32);
  }

  /// Get responsive font size for body
  static double getBodySize(BuildContext context) {
    return getResponsiveValue(context, mobile: 14, tablet: 15, desktop: 16);
  }

  /// Get responsive spacing
  static double getResponsiveSpacing(BuildContext context) {
    return getResponsiveValue(context, mobile: 8, tablet: 12, desktop: 16);
  }
}

enum DeviceType { mobile, tablet, desktop }
