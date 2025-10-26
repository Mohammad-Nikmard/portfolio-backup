import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';

class ImplementedProjectWidget extends StatefulWidget {
  const ImplementedProjectWidget({super.key});

  @override
  State<ImplementedProjectWidget> createState() =>
      _ImplementedProjectWidgetState();
}

class _ImplementedProjectWidgetState extends State<ImplementedProjectWidget>
    with TickerProviderStateMixin {
  late Animation animation;
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    animationController.repeat(
      reverse: true,
    );

    animation = TweenSequence<double>(
      [
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 0.0, end: 1.0),
          weight: 1,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 1.0, end: 2.0),
          weight: 1,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 2.0, end: 3.0),
          weight: 1,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 3.0, end: 2.0),
          weight: 1,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 2.0, end: 1.0),
          weight: 1,
        ),
        TweenSequenceItem<double>(
          tween: Tween<double>(begin: 1.0, end: 0.0),
          weight: 1,
        ),
      ],
    ).animate(animationController);
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        children: [
          const Text(
            'Implemented Projects',
            style: TextStyle(
              fontFamily: FontFamily.sfb,
              color: AppColors.grayMed,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 28),
          AnimatedBuilder(
            animation: animation,
            builder: (context, _) {
              return Column(
                children: [
                  AnimatedOpacity(
                    opacity: animation.value >= 1.0 ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Assets.svg.arrowDownMed.svg(),
                  ),
                  const SizedBox(height: 10),
                  AnimatedOpacity(
                    opacity: animation.value >= 2 ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Assets.svg.arrowDownLarge.svg(),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
