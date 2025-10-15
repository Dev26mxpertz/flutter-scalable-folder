// lib/src/core/error/error_handler.dart
import 'package:flutter/material.dart';

class ErrorHandler {
  static void handleError(BuildContext context, Object error) {
    // Show snackbar or dialog based on error type
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error.toString()))
    );
  }
}
