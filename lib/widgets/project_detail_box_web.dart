import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/model/sample.dart';

class ProjectDetailBoxWeb extends StatelessWidget {
  const ProjectDetailBoxWeb({
    super.key,
    this.reverse = false,
    required this.sample,
  });
  final bool reverse;
  final Sample sample;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 100),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Builder(
            builder: (context) {
              if (reverse) {
                return _WhiteBox(
                  reverse: reverse,
                  sample: sample,
                );
              } else {
                return _PicBox(
                  reverse: reverse,
                  imagePath: sample.imagePath,
                );
              }
            },
          ),
          const SizedBox(width: 26),
          Builder(
            builder: (context) {
              if (reverse) {
                return _PicBox(
                  reverse: reverse,
                  imagePath: sample.imagePath,
                );
              } else {
                return _WhiteBox(
                  reverse: reverse,
                  sample: sample,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

class _WhiteBox extends StatelessWidget {
  const _WhiteBox({
    required this.reverse,
    required this.sample,
  });
  final bool reverse;
  final Sample sample;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 466,
      width: 664,
      padding: const EdgeInsets.symmetric(vertical: 37, horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: !reverse ? const Radius.circular(15) : Radius.zero,
          bottomRight: !reverse ? const Radius.circular(15) : Radius.zero,
          topLeft: reverse ? const Radius.circular(15) : Radius.zero,
          bottomLeft: reverse ? const Radius.circular(15) : Radius.zero,
        ),
        color: Colors.white,
        boxShadow: const [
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
    required this.reverse,
    required this.imagePath,
  });
  final bool reverse;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 466,
      width: 459,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: !reverse ? const Radius.circular(15) : Radius.zero,
          bottomLeft: !reverse ? const Radius.circular(15) : Radius.zero,
          topRight: reverse ? const Radius.circular(15) : Radius.zero,
          bottomRight: reverse ? const Radius.circular(15) : Radius.zero,
        ),
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage(imagePath),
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
      spacing: 28,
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
                    Assets.svg.arrowRightFilled.svg(),
                    Text(
                      sample.strengthPoints[index],
                      style: const TextStyle(
                        fontFamily: FontFamily.sfb,
                        color: AppColors.grayDark,
                        fontSize: 14,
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
