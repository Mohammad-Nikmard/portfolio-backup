import 'package:flutter/material.dart';
import 'package:portfolio/constants/app_colors.dart';
import 'package:portfolio/constants/texts.dart';
import 'package:portfolio/gen/assets.gen.dart';
import 'package:portfolio/gen/fonts.gen.dart';
import 'package:portfolio/model/sample.dart';
import 'package:portfolio/util/sample_list.dart';
import 'package:portfolio/widgets/contact_info.dart';
import 'package:portfolio/widgets/custom_app_bar.dart';
import 'package:portfolio/widgets/custom_footer.dart';
import 'package:portfolio/widgets/implemented_projects_widget.dart';
import 'package:portfolio/widgets/my_skills_widget.dart';
import 'package:portfolio/widgets/project_detail_box_web.dart';
import 'package:portfolio/widgets/projects_overview_loop.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:web_smooth_scroll/web_smooth_scroll.dart';

class WebScreen extends StatefulWidget {
  const WebScreen({super.key});

  @override
  State<WebScreen> createState() => _WebScreenState();
}

class _WebScreenState extends State<WebScreen> with TickerProviderStateMixin {
  late ScrollController scrollController;
  late List<AnimationController> animationConrollerList;
  late List<Animation<double>> fadeInAnimationList;
  late List<Animation<Offset>> slideAnimationList;

  final List<Sample> sampleList = getSampleList();

  @override
  void initState() {
    scrollController = ScrollController();

    animationConrollerList = List.generate(
      sampleList.length,
      (index) {
        return AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 800),
        );
      },
    );

    slideAnimationList = animationConrollerList
        .map(
          (controller) => Tween<Offset>(
            begin: const Offset(0.2, 0),
            end: const Offset(0, 0),
          ).animate(
            CurvedAnimation(
              parent: controller,
              curve: Curves.easeInOutSine,
            ),
          ),
        )
        .toList();

    fadeInAnimationList = animationConrollerList
        .map(
          (controller) => Tween<double>(
            begin: 0.0,
            end: 1.0,
          ).animate(
            CurvedAnimation(
              parent: controller,
              curve: Curves.easeInOutSine,
            ),
          ),
        )
        .toList();

    super.initState();
  }

  void _triggerAnimationForward(int index) {
    if (!animationConrollerList[index].isCompleted) {
      animationConrollerList[index].forward();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    for (var controller in animationConrollerList) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backColor,
      body: SafeArea(
        child: WebSmoothScroll(
          controller: scrollController,
          scrollAnimationLength: 500,
          child: ScrollConfiguration(
            behavior:
                ScrollConfiguration.of(context).copyWith(scrollbars: false),
            child: CustomScrollView(
              physics: const NeverScrollableScrollPhysics(),
              controller: scrollController,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.only(top: 40, bottom: 95),
                  sliver: SliverToBoxAdapter(
                    child: Align(
                      alignment: Alignment.center,
                      child: CustomAppBar(
                        controller: scrollController,
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: _SkillHeader(),
                ),
                const SliverPadding(
                  padding: EdgeInsets.only(top: 25, bottom: 70),
                  sliver: SliverToBoxAdapter(
                    child: _IntroductionHeader(),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: MySkillsWidget(),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(vertical: 132),
                  sliver: SliverToBoxAdapter(
                    child: ProjectsOverviewLoop(
                      sampleList: sampleList,
                    ),
                  ),
                ),
                const SliverPadding(
                  padding: EdgeInsets.only(bottom: 80),
                  sliver: SliverToBoxAdapter(
                    child: ImplementedProjectWidget(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: List.generate(
                      sampleList.length,
                      (index) {
                        return VisibilityDetector(
                          key: Key('item $index'),
                          onVisibilityChanged: (info) {
                            if (info.visibleFraction > 0.25) {
                              _triggerAnimationForward(index);
                            }
                          },
                          child: AnimatedBuilder(
                            animation: animationConrollerList[index],
                            builder: (context, animation) {
                              return SlideTransition(
                                position: slideAnimationList[index],
                                child: FadeTransition(
                                  opacity: fadeInAnimationList[index],
                                  child: ProjectDetailBoxWeb(
                                    reverse: index.isOdd,
                                    sample: sampleList[index],
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: ContactInfo(),
                ),
                const SliverToBoxAdapter(
                  child: CustomFooter(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillHeader extends StatelessWidget {
  const _SkillHeader();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          const Column(
            children: [
              Text(
                Texts.profession,
                style: TextStyle(
                  fontFamily: FontFamily.sfb,
                  fontSize: 100,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      offset: Offset(3, 3),
                      blurRadius: 5,
                      color: Color(0xfff6f7f9),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: -65,
            child: Padding(
              padding: const EdgeInsets.only(right: 212),
              child: Assets.svg.starLarge.svg(),
            ),
          ),
          Positioned(
            left: -30,
            bottom: 30,
            child: Assets.svg.starMed.svg(),
          ),
          Positioned(
            right: -30,
            top: 20,
            child: Assets.svg.starMed.svg(),
          ),
        ],
      ),
    );
  }
}

class _IntroductionHeader extends StatelessWidget {
  const _IntroductionHeader();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    const TextSpan(
                      text: "Hi ",
                      style: TextStyle(
                        fontFamily: FontFamily.sfm,
                        color: AppColors.grayDark,
                        fontSize: 34,
                      ),
                    ),
                    WidgetSpan(
                      child: Image.asset(
                        Assets.images.shakingHand.path,
                      ),
                    ),
                    const TextSpan(
                      text: " , i'm Mohammad Nikmard. Mobile Developer",
                      style: TextStyle(
                        fontFamily: FontFamily.sfm,
                        color: AppColors.grayDark,
                        fontSize: 34,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SizedBox(
                width: 725,
                child: Text(
                  Texts.introduction,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: FontFamily.sfr,
                    color: AppColors.grayLight,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: -45,
            bottom: -25,
            child: Assets.svg.starLarge.svg(),
          ),
        ],
      ),
    );
  }
}
