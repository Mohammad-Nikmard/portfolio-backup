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
import 'package:portfolio/widgets/project_detail_box_mobile.dart';
import 'package:portfolio/widgets/projects_overview_loop.dart';
import 'package:web_smooth_scroll/web_smooth_scroll.dart';

class MobileScreen extends StatefulWidget {
  const MobileScreen({super.key});

  @override
  State<MobileScreen> createState() => _MobileScreenState();
}

class _MobileScreenState extends State<MobileScreen> {
  late ScrollController scrollController;

  final List<Sample> sampleList = getSampleList();

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backColor,
      body: WebSmoothScroll(
        controller: scrollController,
        child: CustomScrollView(
          physics: const NeverScrollableScrollPhysics(),
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: CustomAppBar(
                controller: scrollController,
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.symmetric(vertical: 50),
              sliver: SliverToBoxAdapter(
                child: _SkillHeader(),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.only(bottom: 70),
              sliver: SliverToBoxAdapter(
                child: _IntroductionHeader(),
              ),
            ),
            const SliverToBoxAdapter(
              child: MySkillsWidget(),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: 60),
              sliver: SliverToBoxAdapter(
                child: ProjectsOverviewLoop(
                  sampleList: sampleList,
                ),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.only(bottom: 30),
              sliver: SliverToBoxAdapter(
                child: ImplementedProjectWidget(),
              ),
            ),
            SliverToBoxAdapter(
              child: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: sampleList.length,
                itemBuilder: (context, index) {
                  return ProjectDetailBoxMobile(
                    sample: sampleList[index],
                  );
                },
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
                  fontSize: 34,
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
            top: -50,
            left: 0,
            child: Assets.svg.starLarge.svg(
              height: 78,
              width: 78,
            ),
          ),
          Positioned(
            right: 20,
            bottom: -40,
            child: Assets.svg.starMed.svg(
              height: 37,
              width: 37,
            ),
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Hi ",
                        style: TextStyle(
                          fontFamily: FontFamily.sfm,
                          color: AppColors.grayDark,
                          fontSize: 20,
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
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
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
            right: 20,
            bottom: -45,
            child: Assets.svg.starLarge.svg(),
          ),
        ],
      ),
    );
  }
}
