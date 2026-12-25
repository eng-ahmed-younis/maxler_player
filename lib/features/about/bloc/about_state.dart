import 'package:equatable/equatable.dart';
import 'package:maxler_player/core/constants/release_links.dart';

final class AboutState extends Equatable {
  final String appName;
  final String version;
  final String buildNumber;
  final String appLink;
  final bool isLoading;
  final bool isLinkCopied;

  const AboutState({
    this.appName = 'Maxler Player',
    this.version = '1.0.0',
    this.buildNumber = '1',
    this.appLink = ReleaseLinks.download,
    this.isLoading = false,
    this.isLinkCopied = false,
  });

  AboutState copyWith({
    String? appName,
    String? version,
    String? buildNumber,
    String? appLink,
    bool? isLoading,
    bool? isLinkCopied,
  }) {
    return AboutState(
      appName: appName ?? this.appName,
      version: version ?? this.version,
      buildNumber: buildNumber ?? this.buildNumber,
      appLink: appLink ?? this.appLink,
      isLoading: isLoading ?? this.isLoading,
      isLinkCopied: isLinkCopied ?? this.isLinkCopied,
    );
  }

  @override
  List<Object?> get props => [
    appName,
    version,
    buildNumber,
    appLink,
    isLoading,
    isLinkCopied,
  ];
}
