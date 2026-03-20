import 'package:farmer_eats/core/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:farmer_eats/core/di/service_locator.dart';
import 'package:farmer_eats/core/router/app_router.dart';
import 'package:farmer_eats/features/onboarding/bloc/onboarding_cubit.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(
        storageService: ServiceLocator.instance.storageService,
      ),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (page) {
                    context.read<OnboardingCubit>().onPageChanged(page);
                  },
                  children: [
                    _OnboardingPage(
                      svgPath: Assets.onboarding1,
                      title: 'Quality',
                      description:
                          'Sell your farm fresh products directly to consumers, cutting out the middleman and reducing emissions of the global supply chain.',
                      colorScheme: Color(0xFF5EA25F),
                    ),
                    _OnboardingPage(
                      svgPath: Assets.onboarding2,
                      title: 'Convenient',
                      description:
                          'Our team of delivery drivers will make sure your orders are picked up on time and promptly delivered to your customers.',
                      colorScheme: Color(0xFFD5715B),
                    ),
                    _OnboardingPage(
                      svgPath: Assets.onboarding3,
                      title: 'Local',
                      description:
                          "We love the earth and know you do too! Join us in reducing our local carbon footprint one order at a time.",
                      colorScheme: Color(0xFFF8C569),
                    ),
                  ],
                ),
              ),

              // Page indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  OnboardingCubit.totalPages,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 6.h,
                    width: state.currentPage == index ? 12.w : 6.w,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),

              // Action button
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 24.w),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.r),
                  color: switch (state.currentPage) {
                    0 => Color(0xFF5EA25F),
                    1 => Color(0xFFD5715B),
                    2 => Color(0xFFF8C569),
                    _ => Colors.black,
                  },
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(
                      vertical: 12.h,
                      horizontal: 24.w,
                    ),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    splashFactory: NoSplash.splashFactory,
                    shadowColor: Colors.transparent,
                  ),

                  onPressed: () async {
                    if (state.isLastPage) {
                      await context
                          .read<OnboardingCubit>()
                          .completeOnboarding();
                      if (context.mounted) {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRouter.signup,
                          (route) => false,
                        );
                      }
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    "Join The Movement!",
                    style: TextStyle(fontSize: 16.sp, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouter.login,
                    (route) => false,
                  );
                },
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
            ],
          );
        },
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final String svgPath;
  final String title;
  final String description;
  final Color colorScheme;

  const _OnboardingPage({
    required this.svgPath,
    required this.title,
    required this.description,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: colorScheme,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(flex: 5, child: SvgPicture.asset(svgPath)),
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(52.r),
                  topRight: Radius.circular(52.r),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(height: 28.h),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: Text(
                      description,
                      style: TextStyle(fontSize: 14.sp, color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
