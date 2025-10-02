import 'package:currency_rate_calculator/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SnackbarUtil {
  static void showSnackbbar(BuildContext context, String message) {
    final snackBar = SnackBar(
      content: Text(message),
      duration: Duration(seconds: 1),
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.black,
      action: SnackBarAction(
        label: "Dismiss",
        textColor: AppColors.white,
        onPressed: () {},
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
