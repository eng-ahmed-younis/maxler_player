import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/theme/system/app_system_bar_style.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/utils/extention/theme_context_extension.dart';
import 'package:maxler_player/features/about/bloc/about_bloc.dart';
import 'package:maxler_player/features/about/bloc/about_event.dart';
import 'package:maxler_player/features/about/bloc/about_state.dart';
import 'package:maxler_player/features/about/widgets/widgets.dart';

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
                  context.currentLocalizations.aboutMaxlerPlayer,
                  style: TextStyle(
                    color: appColors.textPrimary,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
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
                    SizedBox(height: 32.h),
                    AboutFeaturesCard(appColors: appColors),
                    SizedBox(height: 32.h),
                    AboutSpecsSection(appColors: appColors),
                    SizedBox(height: 32.h),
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
                    SizedBox(height: 32.h),
                    AboutQuickActions(
                      appColors: appColors,
                      onActionTap: (url) {
                        aboutBloc.add(OpenSocialLinkEvent(url: url));
                      },
                    ),
                    SizedBox(height: 32.h),
                    AboutSocialLinks(
                      appColors: appColors,
                      onSocialTap: (url) {
                        aboutBloc.add(OpenSocialLinkEvent(url: url));
                      },
                    ),
                    SizedBox(height: 48.h),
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
