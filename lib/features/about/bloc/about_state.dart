import 'package:equatable/equatable.dart';

final class AboutState extends Equatable {
  final String appName;
  final String version;
  final String buildNumber;
  final String appLink;
  final bool isLoading;
  final bool isCheckingUpdate;
  final String? updateStatus;
  final bool isLinkCopied;

  const AboutState({
    this.appName = 'Maxler Player',
    this.version = '1.0.0',
    this.buildNumber = '1',
    this.appLink = 'https://maxler.app/download',
    this.isLoading = false,
    this.isCheckingUpdate = false,
    this.updateStatus,
    this.isLinkCopied = false,
  });

  AboutState copyWith({
    String? appName,
    String? version,
    String? buildNumber,
    String? appLink,
    bool? isLoading,
    bool? isCheckingUpdate,
    String? Function()? updateStatus,
    bool? isLinkCopied,
  }) {
    return AboutState(
      appName: appName ?? this.appName,
      version: version ?? this.version,
      buildNumber: buildNumber ?? this.buildNumber,
      appLink: appLink ?? this.appLink,
      isLoading: isLoading ?? this.isLoading,
      isCheckingUpdate: isCheckingUpdate ?? this.isCheckingUpdate,
      updateStatus: updateStatus != null ? updateStatus() : this.updateStatus,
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
        isCheckingUpdate,
        updateStatus,
        isLinkCopied,
      ];
}
