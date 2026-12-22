import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/navigation/app_routes.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/extention/rtl_context_extension.dart';
import 'package:maxler_player/features/on_board/bloc/on_board_bloc.dart';
import 'package:maxler_player/features/on_board/pages/on_boarding_one.dart';
import 'package:maxler_player/features/on_board/pages/on_boarding_two.dart';
import 'package:maxler_player/features/on_board/pages/on_boarding_third.dart';

import '../../core/theme/system/app_system_bar_style.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // i make filed init not use initState() because it not need any data or args
  // from widget it use default value
  final PageController _pageController = PageController();

  void _nextPage() {
    final currentState = context.read<OnBoardBloc>().state;
    if (currentState.currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipPage() {
    _pageController.animateToPage(
      2,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _completeOnboarding() {
    context.read<OnBoardBloc>().add(const OnBoardEvent.completeOnboarding());
  }

  void _previousPage() {
    final currentState = context.read<OnBoardBloc>().state;
    if (currentState.currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onStateChanged(BuildContext context, OnBoardState state) {
    if (state.effect == AppSideEffect.navigate) {
      switch (state.navigation) {
        case OnBoardNavigation.navigateToHome:
          context.go(AppRoutes.home);
          break;
        case OnBoardNavigation.navigateToPermission:
          context.go(AppRoutes.permissions);
          break;
        case OnBoardNavigation.none:
          break;
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSystemBarStyle.styleFor(context),
      child: BlocConsumer<OnBoardBloc, OnBoardState>(
        listenWhen: (previous, current) => previous.effectId != current.effectId,
        listener: (context, state) {
          _onStateChanged(context, state);
        },
        builder: (context, state) {
          final currentPage = state.currentPage;

          return Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  scrollDirection: Axis.horizontal,
                  reverse: context.isRtl,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    context.read<OnBoardBloc>().add(OnBoardEvent.pageChanged(pageIndex: index));
                  },
                  children: [
                    OnBoardingOne(
                      currentPage: currentPage,
                      onNext: _nextPage,
                      onSkip: _skipPage,
                    ),
                    OnBoardingTwo(
                      currentPage: currentPage,
                      onNext: _nextPage,
                      onBack: _previousPage,
                      onSkip: _skipPage,
                    ),
                    OnBoardingThird(
                      currentPage: currentPage,
                      onNext: _completeOnboarding,
                      onBack: _previousPage,
                      onSkip: _skipPage,
                      onExploreDemo: _completeOnboarding,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
