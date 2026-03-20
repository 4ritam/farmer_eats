import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:farmer_eats/core/di/service_locator.dart';
import 'package:farmer_eats/core/router/app_router.dart';
import 'package:farmer_eats/features/onboarding/bloc/onboarding_cubit.dart';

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
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OnboardingCubit, OnboardingState>(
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
                        icon: Icons.agriculture,
                        title: 'Fresh From the Farm',
                        description:
                            'Get fresh, locally sourced produce delivered straight from farms near you.',
                      ),
                      _OnboardingPage(
                        icon: Icons.delivery_dining,
                        title: 'Fast Delivery',
                        description:
                            'Quick and reliable delivery to your doorstep, keeping everything fresh.',
                      ),
                      _OnboardingPage(
                        icon: Icons.handshake,
                        title: 'Support Local Farmers',
                        description:
                            'Every purchase directly supports local farmers and sustainable agriculture.',
                      ),
                    ],
                  ),
                ),

                // Page indicator
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      OnboardingCubit.totalPages,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        height: 8.h,
                        width: state.currentPage == index ? 24.w : 8.w,
                        decoration: BoxDecoration(
                          color: state.currentPage == index
                              ? colorScheme.primary
                              : colorScheme.primary.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                  ),
                ),

                // Action button
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 16.h,
                  ),
                  child: ElevatedButton(
                    onPressed: () async {
                      if (state.isLastPage) {
                        await context
                            .read<OnboardingCubit>()
                            .completeOnboarding();
                        if (context.mounted) {
                          Navigator.pushReplacementNamed(
                            context,
                            AppRouter.login,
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
                      state.isLastPage ? 'Get Started' : 'Next',
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 120.sp, color: colorScheme.primary),
          SizedBox(height: 40.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          Text(
            description,
            style: TextStyle(
              fontSize: 16.sp,
              color: colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
