import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/util/context_extension.dart';

class CircularIconTitle extends StatefulWidget {
  const CircularIconTitle({
    super.key,
    required this.text,
    required this.icon,
    this.onTapped,
    this.animationAlignment = Alignment.centerLeft,
  });
  final String text;
  final SvgPicture icon;
  final VoidCallback? onTapped;
  final Alignment animationAlignment;

  @override
  State<CircularIconTitle> createState() => _CircularIconTitleState();
}

class _CircularIconTitleState extends State<CircularIconTitle> {
  double scaleValue = 1.0;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (info) {
        setState(() {
          scaleValue = 1.4;
        });
      },
      onExit: (info) {
        setState(() {
          scaleValue = 1.0;
        });
      },
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onTapped?.call(),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: widget.animationAlignment,
          scale: scaleValue,
          child: Row(
            children: [
              Container(
                height: 41,
                width: 41,
                decoration: const BoxDecoration(
                  color: Color(0xffE0DFF5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: widget.icon,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.text,
                style: TextStyle(
                  fontFamily: FontFamily.sfm,
                  color: Colors.black,
                  fontSize: context.isMobile ? 16 : 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
