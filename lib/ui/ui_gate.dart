import 'package:flutter/material.dart';
import 'package:portfolio/ui/mobile_screen.dart';
import 'package:portfolio/ui/web_screen.dart';
import 'package:portfolio/util/context_extension.dart';

class UiGate extends StatelessWidget {
  const UiGate({super.key});

  @override
  Widget build(BuildContext context) {
    return context.isMobile ? const MobileScreen() : const WebScreen();
  }
}
