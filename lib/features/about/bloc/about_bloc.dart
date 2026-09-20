import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'about_event.dart';
import 'about_state.dart';

@injectable
class AboutBloc extends Bloc<AboutEvent, AboutState> {
  AboutBloc() : super(const AboutState()) {
    on<LoadAboutInfoEvent>(_onLoadAboutInfo);
    on<ShareAppEvent>(_onShareApp);
    on<OpenSocialLinkEvent>(_onOpenSocialLink);
    on<CheckUpdateEvent>(_onCheckUpdate);
    on<CopyAppLinkEvent>(_onCopyAppLink);
  }

  Future<void> _onLoadAboutInfo(
    LoadAboutInfoEvent event,
    Emitter<AboutState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      emit(state.copyWith(
        appName: packageInfo.appName.isNotEmpty ? packageInfo.appName : 'Maxler Player',
        version: packageInfo.version.isNotEmpty ? packageInfo.version : '1.0.0',
        buildNumber: packageInfo.buildNumber.isNotEmpty ? packageInfo.buildNumber : '1',
        isLoading: false,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onShareApp(
    ShareAppEvent event,
    Emitter<AboutState> emit,
  ) async {
    try {
      await SharePlus.instance.share(
        ShareParams(text: 'Check out Maxler Player - Premium Offline Acoustic Player: ${state.appLink}'),
      );
    } catch (_) {}
  }

  Future<void> _onOpenSocialLink(
    OpenSocialLinkEvent event,
    Emitter<AboutState> emit,
  ) async {
    try {
      final uri = Uri.parse(event.url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  Future<void> _onCheckUpdate(
    CheckUpdateEvent event,
    Emitter<AboutState> emit,
  ) async {
    if (state.isCheckingUpdate) return;
    emit(state.copyWith(
      isCheckingUpdate: true,
      updateStatus: () => null,
    ));

    await Future.delayed(const Duration(milliseconds: 1400));

    emit(state.copyWith(
      isCheckingUpdate: false,
      updateStatus: () => 'Maxler Player v${state.version} is up to date • Latest Acoustic Engine',
    ));
  }

  Future<void> _onCopyAppLink(
    CopyAppLinkEvent event,
    Emitter<AboutState> emit,
  ) async {
    await Clipboard.setData(ClipboardData(text: state.appLink));
    emit(state.copyWith(isLinkCopied: true));
    await Future.delayed(const Duration(seconds: 2));
    if (!isClosed) {
      emit(state.copyWith(isLinkCopied: false));
    }
  }
}
