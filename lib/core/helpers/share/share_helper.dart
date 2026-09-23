import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../ui/ui_helper.dart';

abstract final class ShareHelper {
  /// Shares plain text or app links.
  /// Returns `true` if sharing succeeded, `false` otherwise.
  static Future<bool> shareText(
    String text, {
    String? subject,
    BuildContext? context,
  }) async {
    if (text.trim().isEmpty) {
      if (context != null && context.mounted) {
        UiHelper.showSnackBar(
          context,
          message: 'Nothing to share.',
          isError: true,
        );
      }
      return false;
    }

    try {
      final result = await SharePlus.instance.share(
        ShareParams(text: text, subject: subject),
      );
      return result.status == ShareResultStatus.success;
    } catch (e) {
      if (context != null && context.mounted) {
        UiHelper.showSnackBar(
          context,
          message: 'Failed to share content: $e',
          isError: true,
        );
      }
      return false;
    }
  }

  /// Shares a local file given its absolute file path (`String`).
  /// Returns `true` if sharing succeeded, `false` otherwise.
  static Future<bool> shareFile(
    String filePath, {
    String? text,
    String? subject,
    BuildContext? context,
  }) async {
    if (filePath.trim().isEmpty) {
      if (context != null && context.mounted) {
        UiHelper.showSnackBar(
          context,
          message: 'File path is empty or invalid.',
          isError: true,
        );
      }
      return false;
    }

    try {
      // XFile is Flutter's cross-platform file abstraction provided by `cross_file` / `share_plus`.
      // It wraps a local file path into a unified file instance required by `ShareParams`.

      /**
       * XFile (Cross-Platform File) converts a local file path (or binary byte stream) into a unified file object that can be used seamlessly across all platforms:
       * 📱 Android & iOS: Wraps native file paths safely for native intent/share sheets.
       * 🌐 Web: Wraps in-memory bytes or Blob URLs (since web browsers don't have direct local disk path access).
       * 💻 Desktop (macOS, Windows, Linux): Handles desktop file paths uniformly.
       * That is why share_plus uses XFile — so the exact same sharing code works across every single platform Flutter supports!
       */
      final xFile = XFile(filePath);
      final result = await SharePlus.instance.share(
        ShareParams(
          text: text,
          subject: subject,
          files: [xFile],
        ),
      );
      return result.status == ShareResultStatus.success;
    } catch (e) {
      if (context != null && context.mounted) {
        UiHelper.showSnackBar(
          context,
          message: 'Unable to share file. Please try again.',
          isError: true,
        );
      }
      return false;
    }
  }
}
