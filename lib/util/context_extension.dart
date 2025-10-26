import 'package:flutter/material.dart';

extension SizeExtention on BuildContext {
  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => screenWidth < 800;
}
