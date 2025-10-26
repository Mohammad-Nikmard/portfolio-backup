import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.width,
    required this.text,
    required this.onTapped,
    this.icon,
  });
  final double width;
  final String text;
  final VoidCallback onTapped;
  final Widget? icon;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool onHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (event) {
        setState(() {
          onHovered = true;
        });
      },
      onExit: (event) {
        setState(() {
          onHovered = false;
        });
      },
      child: GestureDetector(
        onTap: () => widget.onTapped(),
        child: AnimatedContainer(
          height: 51,
          width: widget.width,
          duration: const Duration(milliseconds: 500),
          curve: Curves.decelerate,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(
              Radius.circular(50),
            ),
            color: AppColors.purpleColor,
            boxShadow: onHovered
                ? [
                    BoxShadow(
                      color: AppColors.purpleColor.withValues(alpha: 0.4),
                      blurRadius: 10,
                      spreadRadius: 0,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                widget.text,
                style: const TextStyle(
                  fontFamily: FontFamily.sfr,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 5),
              Builder(
                builder: (context) {
                  if (widget.icon == null) {
                    return Assets.svg.arrowRight.svg();
                  } else {
                    return widget.icon!;
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
