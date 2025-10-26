import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/model/sample.dart';

class ProjectDetailBoxMobile extends StatelessWidget {
  const ProjectDetailBoxMobile({
    super.key,
    required this.sample,
  });
  final Sample sample;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35),
      child: Column(
        spacing: 35,
        children: [
          _PicBox(
            imagePath: sample.imagePath,
          ),
          _WhiteBox(
            sample: sample,
          ),
        ],
      ),
    );
  }
}

class _WhiteBox extends StatelessWidget {
  const _WhiteBox({
    required this.sample,
  });
  final Sample sample;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 492,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0xfff9fafc),
            blurRadius: 10,
            spreadRadius: 0,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: _DetailData(
        sample: sample,
      ),
    );
  }
}

class _PicBox extends StatelessWidget {
  const _PicBox({
    required this.imagePath,
  });
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 394,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 26),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(15),
        ),
        image: DecorationImage(
          image: AssetImage(
            imagePath,
          ),
          fit: BoxFit.cover,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0xfff9fafc),
            blurRadius: 10,
            spreadRadius: 0,
            offset: Offset(0, 0),
          ),
        ],
      ),
    );
  }
}

class _DetailData extends StatelessWidget {
  const _DetailData({
    required this.sample,
  });
  final Sample sample;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 22,
      children: [
        Text(
          sample.name,
          textAlign: TextAlign.start,
          style: const TextStyle(
            fontFamily: FontFamily.sfb,
            fontSize: 20,
            color: AppColors.grayDark,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          spacing: 10,
          children: [
            Assets.svg.clock.svg(
              height: 24,
              width: 24,
            ),
            Text(
              sample.startingDate,
              style: const TextStyle(
                fontFamily: FontFamily.sfr,
                color: AppColors.grayLight,
                fontSize: 16,
              ),
            ),
            const Text(
              '-',
              style: TextStyle(
                fontFamily: FontFamily.sfr,
                color: AppColors.grayLight,
                fontSize: 16,
              ),
            ),
            Text(
              sample.endingDate,
              style: const TextStyle(
                fontFamily: FontFamily.sfr,
                color: AppColors.grayLight,
                fontSize: 16,
              ),
            ),
          ],
        ),
        Text(
          sample.description,
          style: const TextStyle(
            fontFamily: FontFamily.sfr,
            color: AppColors.grayLight,
            fontSize: 16,
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: sample.strengthPoints.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: Row(
                  spacing: 11,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Assets.svg.arrowRightFilled.svg(
                      height: 18,
                      width: 18,
                    ),
                    Text(
                      sample.strengthPoints[index],
                      style: const TextStyle(
                        fontFamily: FontFamily.sfb,
                        color: AppColors.grayDark,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
