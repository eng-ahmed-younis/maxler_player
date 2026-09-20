import 'package:equatable/equatable.dart';

sealed class AboutEvent extends Equatable {
  const AboutEvent();

  @override
  List<Object?> get props => [];
}

final class LoadAboutInfoEvent extends AboutEvent {
  const LoadAboutInfoEvent();
}

final class ShareAppEvent extends AboutEvent {
  const ShareAppEvent();
}

final class OpenSocialLinkEvent extends AboutEvent {
  final String url;

  const OpenSocialLinkEvent({required this.url});

  @override
  List<Object?> get props => [url];
}

final class CheckUpdateEvent extends AboutEvent {
  const CheckUpdateEvent();
}

final class CopyAppLinkEvent extends AboutEvent {
  const CopyAppLinkEvent();
}
