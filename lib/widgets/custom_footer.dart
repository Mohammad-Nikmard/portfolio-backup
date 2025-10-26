import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/fonts.gen.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 86,
      child: ColoredBox(
        color: AppColors.grayMed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 27,
          children: [
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
            const Text(
              'Mohammad Nikmard',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: FontFamily.sfr,
              ),
            ),
            Container(
              height: 8,
              width: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
