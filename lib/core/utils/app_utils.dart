import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

class AppUtils {
  AppUtils._();

  static void showMessage(
      BuildContext context,
      String message, {
        String? title,
        Color bgColor = Colors.black87,
        IconData? icon,
        int seconds = 2,
      }) {
    Flushbar(
      title: title,
      message: message,
      duration: Duration(seconds: seconds),
      backgroundColor: bgColor,
      margin: const EdgeInsets.all(8),
      borderRadius: BorderRadius.circular(12),
      icon: icon != null
          ? Icon(icon, size: 28.0, color: Colors.white)
          : null,
      flushbarPosition: FlushbarPosition.TOP,
      animationDuration: const Duration(milliseconds: 400),
    ).show(context);
  }

  /// Predefined success toast
  static void showSuccess(
      BuildContext context,
      String message, {
        Color? color,
      }) {
    showMessage(
      context,
      message,
      title: "Success",
      bgColor: color ?? Colors.green, // default green
      icon: Icons.check_circle,
    );
  }

  /// Predefined error toast
  static void showError(BuildContext context, String message) {
    showMessage(
      context,
      message,
      title: "Error",
      bgColor: Colors.redAccent,
      icon: Icons.error,
    );
  }

  /// Predefined warning toast
  static void showWarning(BuildContext context, String message) {
    showMessage(
      context,
      message,
      title: "Warning",
      bgColor: Colors.orange,
      icon: Icons.warning,
    );
  }

  /// Predefined info toast
  static void showInfo(BuildContext context, String message) {
    showMessage(
      context,
      message,
      title: "Info",
      bgColor: Colors.blue,
      icon: Icons.info,
    );
  }
}
