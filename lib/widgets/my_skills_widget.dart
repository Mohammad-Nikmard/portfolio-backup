import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/util/context_extension.dart';

class MySkillsWidget extends StatelessWidget {
  const MySkillsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> icons = [
      Assets.images.flutter.path,
      Assets.images.dart.path,
      Assets.images.apple.path,
      Assets.images.android.path,
      Assets.images.kotlin.path,
      Assets.images.python.path,
      Assets.images.sql.path,
      Assets.images.firebase.path,
    ];
    return Align(
      alignment: Alignment.center,
      child: Column(
        children: [
          const Center(
            child: Text(
              'My Skills',
              style: TextStyle(
                fontFamily: FontFamily.sfm,
                fontSize: 16,
                color: AppColors.grayDark,
              ),
            ),
          ),
          Container(
            width: 79,
            margin: const EdgeInsets.only(top: 3, bottom: 27),
            height: 3,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(5),
              ),
              color: AppColors.grayDark,
            ),
          ),
          SizedBox(
            width: context.screenWidth,
            child: Wrap(
              spacing: 40,
              runSpacing: 40,
              direction: Axis.horizontal,
              alignment: WrapAlignment.center,
              children: List<Widget>.generate(
                icons.length,
                (index) {
                  return Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: AppColors.backColor,
                      image: DecorationImage(
                        image: AssetImage(
                          icons[index],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
