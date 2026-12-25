abstract final class ReleaseLinks {
  static const download = String.fromEnvironment('MAXLER_DOWNLOAD_URL');
  static const privacy = String.fromEnvironment('MAXLER_PRIVACY_URL');
  static const website = String.fromEnvironment('MAXLER_WEBSITE_URL');
  static const support = String.fromEnvironment('MAXLER_SUPPORT_URL');
}
