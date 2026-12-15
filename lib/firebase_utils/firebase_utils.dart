import 'package:flutter/material.dart';

class FirebaseUtils {
  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF5669FF),
        ),
      ),
    );
  }

  static void hideLoading(BuildContext context) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String? title,
    String? posActionName,
    VoidCallback? posAction,
    String? negActionName,
    VoidCallback? negAction,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: title != null ? Text(title) : null,
        content: Text(message),
        actions: [
          if (posActionName != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                posAction?.call();
              },
              child: Text(posActionName),
            ),
          if (negActionName != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                negAction?.call();
              },
              child: Text(negActionName),
            ),
        ],
      ),
    );
  }
}
