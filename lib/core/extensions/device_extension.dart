import 'package:flutter/material.dart';

extension DeviceExtension on BuildContext {
  bool get isTablet => MediaQuery.of(this).size.shortestSide >= 600;

  bool get isTabletV =>
      isTablet && MediaQuery.of(this).orientation == Orientation.portrait;

  bool get isTabletH =>
      isTablet && MediaQuery.of(this).orientation == Orientation.landscape;
}
