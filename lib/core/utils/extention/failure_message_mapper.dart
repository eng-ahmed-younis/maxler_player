import 'package:maxler_player/core/domain/failure.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';

extension FailureMessageMapper on Failure {
  String localizedMessage(AppLocalizations localization) {
    return switch (this) {
      ConnectionFailure() => localization.connectionError,
      TimeoutFailure() => localization.timeoutError,
      UnauthorizedFailure() => localization.unauthorizedError,
      ServerFailure() => localization.serverError,
      InvalidDataFailure() => localization.invalidDataError,
      UnknownFailure() => localization.unknownError,
    };
  }
}
