import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkHelper {
  static Future<void> openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      _showMessage(context, 'Invalid resource link.');
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        await Clipboard.setData(ClipboardData(text: url));
        if (context.mounted) {
          _showMessage(
            context,
            'Could not open browser. Link copied to clipboard: $url',
          );
        }
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: url));
      if (context.mounted) {
        _showMessage(
          context,
          'Could not launch browser. Link copied to clipboard.',
        );
      }
    }
  }

  static Future<void> dialNumber(BuildContext context, String number) async {
    final clean = number.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: clean);
    try {
      final launched = await launchUrl(uri);
      if (!launched && context.mounted) {
        await Clipboard.setData(ClipboardData(text: clean));
        if (context.mounted) {
          _showMessage(
            context,
            'Dialer unavailable. Number $clean copied to clipboard.',
          );
        }
      }
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: clean));
      if (context.mounted) {
        _showMessage(
          context,
          'Dialer unavailable. Number $clean copied to clipboard.',
        );
      }
    }
  }

  static void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }
}
