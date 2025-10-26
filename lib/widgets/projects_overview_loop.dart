import 'package:flutter/material.dart';
import 'package:portfolio/model/sample.dart';
import 'package:portfolio/widgets/project_overview_box.dart';
import 'package:scroll_loop_auto_scroll/scroll_loop_auto_scroll.dart';

class ProjectsOverviewLoop extends StatelessWidget {
  const ProjectsOverviewLoop({
    super.key,
    required this.sampleList,
  });
  final List<Sample> sampleList;

  @override
  Widget build(BuildContext context) {
    return ScrollLoopAutoScroll(
      scrollDirection: Axis.horizontal,
      delay: const Duration(seconds: 1),
      duration: const Duration(seconds: 50),
      gap: 0,
      reverseScroll: false,
      duplicateChild: 1,
      enableScrollInput: true,
      delayAfterScrollInput: const Duration(seconds: 5),
      child: Row(
        spacing: 25,
        children: List<Widget>.generate(
          sampleList.length,
          (index) {
            return ProjectOverviewBox(
              image: sampleList[index].imagePath,
            );
          },
        ),
      ),
    );
  }
}
