import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shows a short snackbar toast message, replacing any existing snackbar.
void showToast(BuildContext context, String msg) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(msg)));
}

/// Standard white AppBar with back button used across secondary detail screens.
AppBar buildAppBar(
  BuildContext context,
  String title, {
  Widget? titleWidget,
  List<Widget>? actions,
}) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: titleWidget == null,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back, size: 20, color: Colors.black87),
      onPressed: () => Navigator.of(context).pop(),
    ),
    title: titleWidget ??
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
    actions: actions,
  );
}

/// Opens an external URL or deep link (Google Maps, tel:, mailto:, wa.me).
Future<void> openUrl(BuildContext context, Uri uri) async {
  try {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      showToast(context, 'Tidak bisa membuka tautan ini di perangkat ini');
    }
  } catch (_) {
    if (context.mounted) {
      showToast(context, 'Tidak bisa membuka tautan ini di perangkat ini');
    }
  }
}
