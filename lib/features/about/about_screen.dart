import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/helpers/helpers.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/about/bloc/about_bloc.dart';
import 'package:maxler_player/features/about/bloc/about_event.dart';
import 'package:maxler_player/features/about/bloc/about_state.dart';
import 'package:maxler_player/features/about/widgets/widgets.dart';
import 'package:maxler_player/core/theme/maxler_typography.dart';
import 'package:maxler_player/core/theme/app_font_weight.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return BlocProvider(
      create: (context) => AboutBloc()..add(const LoadAboutInfoEvent()),
      child: BlocBuilder<AboutBloc, AboutState>(
        builder: (context, state) {
          final aboutBloc = context.read<AboutBloc>();

          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: AppSystemBarStyle.styleFor(context),
            child: Scaffold(
              backgroundColor: appColors.background,
              appBar: AppBar(
                backgroundColor: appColors.background,
                elevation: 0,
                scrolledUnderElevation: 0,
                leading: IconButton(
                  icon: Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_forward_ios_rounded
                        : Icons.arrow_back_ios_new_rounded,
                    color: appColors.textPrimary,
                    size: 20.sp,
                  ),
                  onPressed: () => context.pop(),
                ),
                title: Text(
                  context.l10n.aboutMaxlerPlayer,
                  style: MaxlerTypography.headlineSemiBold20(appColors.textPrimary).copyWith(
                    fontWeight: AppFontWeight.extraBold,
                  ),
                ),
                centerTitle: true,
              ),
              body: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                child: Column(
                  children: [
                    AboutHeaderSection(
                      appColors: appColors,
                      appName: state.appName,
                      version: state.version,
                      buildNumber: state.buildNumber,
                      isCheckingUpdate: state.isCheckingUpdate,
                      updateStatus: state.updateStatus,
                      onCheckUpdate: () {
                        aboutBloc.add(const CheckUpdateEvent());
                      },
                    ),
                    verticalSpacing(32),
                    AboutFeaturesCard(appColors: appColors),
                    verticalSpacing(32),
                    AboutSpecsSection(appColors: appColors),
                    verticalSpacing(32),
                    AboutQrCard(
                      appColors: appColors,
                      appLink: state.appLink,
                      isLinkCopied: state.isLinkCopied,
                      onSharePressed: () {
                        aboutBloc.add(const ShareAppEvent());
                      },
                      onCopyPressed: () {
                        aboutBloc.add(const CopyAppLinkEvent());
                      },
                    ),
                    verticalSpacing(32),
                    AboutQuickActions(
                      appColors: appColors,
                      onActionTap: (url) {
                        aboutBloc.add(OpenSocialLinkEvent(url: url));
                      },
                    ),
                    verticalSpacing(32),
                    AboutSocialLinks(
                      appColors: appColors,
                      onSocialTap: (url) {
                        aboutBloc.add(OpenSocialLinkEvent(url: url));
                      },
                    ),
                    verticalSpacing(48),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
