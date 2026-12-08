import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/app_colors.dart';
import 'package:islami_app/core/app_assets.dart';
import 'package:islami_app/core/app_routes.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});


  static const double _logoDesignWidth = 291;
  static const double _logoDesignHeight = 151;


  static const double _logoBottomGap = 40;
  static const double _imageSideGap = 16;
  static const double _textBottomGap = 90;

  @override
  Widget build(BuildContext context) {
    const buttonTextStyle = TextStyle(
      fontFamily: 'Janna',
      color: AppColors.primaryColor,
      fontSize: 16,
      fontWeight: FontWeight.w600,
    );

    return IntroductionScreen(
      scrollPhysics: const NeverScrollableScrollPhysics(),

      globalBackgroundColor: AppColors.blackColor,
      pages: [
        _buildPage(
          context,
          image: AppAssets.intro1,
          title: 'Welcome To Islmi App',
        ),
        _buildPage(
          context,
          image: AppAssets.intro2,
          title: 'Welcome To Islami',
          body: 'We Are Very Excited To Have You In Our Community',
        ),
        _buildPage(
          context,
          image: AppAssets.intro3,
          title: 'Reading the Quran',
          body: 'Read, and your Lord is the Most Generous',
        ),
        _buildPage(
          context,
          image: AppAssets.intro4,
          title: 'Bearish',
          body: 'Praise the name of your Lord, the Most High',
        ),
        _buildPage(
          context,
          image: AppAssets.intro5,
          title: 'Holy Quran Radio',
          body:
          'You can listen to the Holy Quran Radio through the application for free and easily',
        ),
      ],
      showBackButton: true,
      showNextButton: true,
      showDoneButton: true,
      showSkipButton: false,
      back: const Text('Back', style: buttonTextStyle),
      next: const Text('Next', style: buttonTextStyle),
      done: const Text('Finish', style: buttonTextStyle),
      dotsDecorator: DotsDecorator(
        size: const Size(7, 7),
        color: AppColors.brownColor,
        activeSize: const Size(20, 7),
        activeColor: AppColors.primaryColor,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      onDone: () {
        Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
      },
    );
  }

  PageViewModel _buildPage(
      BuildContext context, {
        required String image,
        required String title,
        String? body,
      }) {
    final size = MediaQuery.of(context).size;

    final logoWidth = size.width * 0.75;
    final logoHeight = logoWidth * (_logoDesignHeight / _logoDesignWidth);

    return PageViewModel(
      titleWidget: const SizedBox.shrink(),
      bodyWidget: SizedBox(
        height: size.height,
        child: Column(
          children: [
            SizedBox(height: size.height * 0.02),
            Image.asset(
              AppAssets.logo,
              width: logoWidth,
              height: logoHeight,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: _logoBottomGap),

            Expanded(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: _imageSideGap),
                child: Center(
                  child: Image.asset(
                    image,
                    width: size.width - (_imageSideGap * 2),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 130,
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Janna',
                      color: AppColors.primaryColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (body != null) ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        body,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Janna',
                          color: AppColors.primaryColor,
                          fontSize: 16,
                          height: 1.8,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: _textBottomGap),
          ],
        ),
      ),
      decoration: const PageDecoration(
        pageColor: AppColors.blackColor,
        contentMargin: EdgeInsets.zero,
        bodyPadding: EdgeInsets.zero,
        bodyAlignment: Alignment.topCenter,
        safeArea: 0,
      ),
    );
  }
}