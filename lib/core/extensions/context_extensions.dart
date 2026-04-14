import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:go_router/go_router.dart';

/// Convenience extensions on [BuildContext] grouped by concern.
extension ContextTheme on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
}

extension ContextMedia on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  EdgeInsets get viewPadding => mediaQuery.viewPadding;
  EdgeInsets get viewInsets => mediaQuery.viewInsets;
  bool get isKeyboardOpen => mediaQuery.viewInsets.bottom > 0;
}

extension ContextNavigation on BuildContext {
  void go(String location, {Object? extra}) =>
      GoRouter.of(this).go(location, extra: extra);

  void push(String location, {Object? extra}) =>
      GoRouter.of(this).push(location, extra: extra);

  void pop<T extends Object?>([T? result]) => GoRouter.of(this).pop(result);

  bool get canPop => GoRouter.of(this).canPop();
}

extension ContextSnackbar on BuildContext {
  ScaffoldMessengerState get _messenger => ScaffoldMessenger.of(this);

  void showSuccessSnackBar(String message) {
    _messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: colorScheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

  void showErrorSnackBar(String message) {
    _messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: colorScheme.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }
}
