import 'package:flutter/material.dart';
import 'package:portfolio/util/context_extension.dart';

class ProjectOverviewBox extends StatelessWidget {
  const ProjectOverviewBox({
    super.key,
    required this.image,
  });
  final String image;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        margin: const EdgeInsets.only(
          top: 10,
          bottom: 10,
        ),
        height: context.screenWidth > 800 ? 420 : 287,
        width: context.screenWidth > 800 ? 466 : 336,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(15),
          ),
          color: Colors.white,
          image: DecorationImage(
            image: AssetImage(image),
            fit: BoxFit.cover,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0xffeff0f2),
              blurRadius: 10,
              spreadRadius: 0,
              offset: Offset(0, 0),
            ),
          ],
        ),
      ),
    );
  }
}
