import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/constants/links.dart';
import 'package:portfolio/constants/texts.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/util/context_extension.dart';
import 'package:portfolio/widgets/circular_icon_title.dart';
import 'package:portfolio/widgets/custom_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return context.isMobile ? const _MobileView() : const _WebView();
  }
}

class _MobileView extends StatelessWidget {
  const _MobileView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 108,
        bottom: 124,
        right: 25,
        left: 25,
      ),
      child: Align(
        alignment: Alignment.center,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'contact me',
              style: TextStyle(
                fontFamily: FontFamily.sfb,
                color: AppColors.grayDark,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 8),
            Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Assets.svg.quote.svg(),
                ),
                const Text(
                  Texts.contactQoute,
                  style: TextStyle(
                    fontFamily: FontFamily.sfr,
                    fontSize: 16,
                    color: Color(0xff969696),
                  ),
                  textAlign: TextAlign.start,
                ),
              ],
            ),
            const SizedBox(height: 26),
            CustomButton(
              icon: Assets.svg.download.svg(),
              width: 250,
              text: 'Download Resume',
              onTapped: () async => await launchUrl(
                Uri.parse(Links.resume),
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 143,
                  child: Center(
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: const BoxDecoration(
                        color: AppColors.grayMed,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(100),
                          bottomLeft: Radius.circular(100),
                          bottomRight: Radius.circular(100),
                        ),
                      ),
                      child: Center(
                        child: Container(
                          height: 94,
                          width: 94,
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
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            Column(
              spacing: 35,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircularIconTitle(
                      text: '@M_theSicko',
                      icon: Assets.svg.telegram.svg(),
                      onTapped: () async {
                        await launchUrl(Uri.parse(Links.telegram));
                      },
                    ),
                    CircularIconTitle(
                      text: 'Mohammad-Nikmard',
                      onTapped: () async {
                        await launchUrl(Uri.parse(Links.github));
                      },
                      icon: Assets.svg.github.svg(),
                      animationAlignment: Alignment.centerRight,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircularIconTitle(
                      text: 'Mohammad Nikmard',
                      onTapped: () async {
                        await launchUrl(Uri.parse(Links.linkedin));
                      },
                      icon: Assets.svg.linkedin.svg(),
                    ),
                    CircularIconTitle(
                      text: '@M_theSicko',
                      icon: Assets.svg.telegram.svg(),
                      animationAlignment: Alignment.centerRight,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WebView extends StatelessWidget {
  const _WebView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 108, bottom: 124),
      child: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: context.screenWidth * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'contact me',
                        style: TextStyle(
                          fontFamily: FontFamily.sfb,
                          color: AppColors.grayDark,
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: context.screenWidth * 0.3,
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: Assets.svg.quote.svg(),
                            ),
                            const Text(
                              Texts.contactQoute,
                              style: TextStyle(
                                fontFamily: FontFamily.sfr,
                                fontSize: 16,
                                color: AppColors.grayLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 143,
                      child: Center(
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: const BoxDecoration(
                            color: AppColors.grayMed,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(100),
                              bottomLeft: Radius.circular(100),
                              bottomRight: Radius.circular(100),
                            ),
                          ),
                          child: Center(
                            child: Container(
                              height: 94,
                              width: 94,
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
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 143,
                    width: context.screenWidth * 0.3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircularIconTitle(
                                text: '@M_theSicko',
                                icon: Assets.svg.telegram.svg(),
                                onTapped: () async {
                                  await launchUrl(Uri.parse(Links.telegram));
                                },
                              ),
                              CircularIconTitle(
                                text: 'Mohammad-Nikmard',
                                icon: Assets.svg.github.svg(),
                                animationAlignment: Alignment.centerRight,
                                onTapped: () async {
                                  await launchUrl(Uri.parse(Links.github));
                                },
                              ),
                            ],
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircularIconTitle(
                                text: 'Mohammad Nikmard',
                                onTapped: () async {
                                  await launchUrl(Uri.parse(Links.linkedin));
                                },
                                icon: Assets.svg.linkedin.svg(),
                              ),
                              CircularIconTitle(
                                text: '@M_theSicko',
                                icon: Assets.svg.telegram.svg(),
                                animationAlignment: Alignment.centerRight,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 27),
              CustomButton(
                icon: Assets.svg.download.svg(),
                width: 250,
                text: 'Download Resume',
                onTapped: () async => await launchUrl(
                  Uri.parse(Links.resume),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
