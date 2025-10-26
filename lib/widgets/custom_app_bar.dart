import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/constants/links.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/util/context_extension.dart';
import 'package:portfolio/widgets/custom_button.dart';
import 'package:super_tooltip/super_tooltip.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomAppBar extends StatefulWidget {
  const CustomAppBar({
    super.key,
    required this.controller,
  });
  final ScrollController controller;

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  late SuperTooltipController githubTooltipController;
  late SuperTooltipController linkedintTooltipController;

  @override
  void initState() {
    githubTooltipController = SuperTooltipController();
    linkedintTooltipController = SuperTooltipController();
    super.initState();
  }

  @override
  void dispose() {
    githubTooltipController.dispose();
    linkedintTooltipController.dispose();
    super.dispose();
  }

  void _scrollToContactMe() {
    widget.controller.animateTo(
      widget.controller.position.maxScrollExtent,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.decelerate,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      duration: const Duration(milliseconds: 500),
      curve: Curves.decelerate,
      height: 83,
      width: context.screenWidth > 800 ? 786 : context.screenWidth,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(50),
        ),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0xfff9fafc),
            blurRadius: 10,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 51,
            width: 51,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  Assets.images.myPhoto.path,
                ),
              ),
            ),
          ),
          Visibility(
            visible: context.screenWidth > 800,
            child: const Row(
              children: [
                SizedBox(width: 16),
                Text(
                  'Mohammad Nikmard',
                  style: TextStyle(
                    fontFamily: FontFamily.sfm,
                    color: AppColors.grayDark,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Visibility(
            visible: context.screenWidth > 800,
            child: Row(
              children: [
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (info) {
                    linkedintTooltipController.showTooltip();
                  },
                  onExit: (info) {
                    linkedintTooltipController.hideTooltip();
                  },
                  child: SuperTooltip(
                    controller: linkedintTooltipController,
                    backgroundColor: Colors.white,
                    borderColor: Colors.transparent,
                    showBarrier: false,
                    hasShadow: true,
                    shadowColor: Colors.grey[100],
                    sigmaX: 0.0,
                    sigmaY: 0.0,
                    content: const Text(
                      'Linkedin Link',
                      style: TextStyle(
                        fontFamily: FontFamily.sfr,
                        fontSize: 16,
                        color: AppColors.grayMed,
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () async {
                        await launchUrl(Uri.parse(Links.linkedin));
                      },
                      child: Assets.svg.linkedin.svg(
                        height: 24,
                        width: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: (info) {
                    githubTooltipController.showTooltip();
                  },
                  onExit: (info) {
                    githubTooltipController.hideTooltip();
                  },
                  child: SuperTooltip(
                    controller: githubTooltipController,
                    backgroundColor: Colors.white,
                    borderColor: Colors.transparent,
                    showBarrier: false,
                    hasShadow: true,
                    shadowColor: Colors.grey[100],
                    sigmaX: 0.0,
                    sigmaY: 0.0,
                    content: const Text(
                      'Github Link',
                      style: TextStyle(
                        fontFamily: FontFamily.sfr,
                        fontSize: 16,
                        color: AppColors.grayMed,
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () async {
                        await launchUrl(Uri.parse(Links.github));
                      },
                      child: Assets.svg.github.svg(
                        height: 24,
                        width: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 30),
              ],
            ),
          ),
          CustomButton(
            onTapped: () => _scrollToContactMe(),
            width: 176,
            text: 'Contact Me',
          ),
        ],
      ),
    );
  }
}
