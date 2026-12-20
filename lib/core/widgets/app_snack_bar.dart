import 'package:material_ui/material_ui.dart';

enum SnackBarType { success, error, warning, info }

abstract final class AppSnackBar {
  static void show(BuildContext context, String message, {SnackBarType type = SnackBarType.info}) {
    final (backgroundColor, foregroundColor, icon) = switch (type) {
      SnackBarType.success => (Colors.green.shade50, Colors.green.shade900, Icons.check_circle_outline),
      SnackBarType.error => (Colors.red.shade50, Colors.red.shade900, Icons.error_outline),
      SnackBarType.warning => (Colors.orange.shade50, Colors.orange.shade900, Icons.warning_amber_rounded),
      SnackBarType.info => (Colors.blue.shade50, Colors.blue.shade900, Icons.info_outline),
    };

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Row(
            spacing: 12,
            children: [
              Icon(icon, color: foregroundColor),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(color: foregroundColor, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 4),
          showCloseIcon: true,
          closeIconColor: foregroundColor,
          elevation: 0.5,
        ),
      );
  }
}

/**
 * Usos:
 * Éxito:
  AppSnackBar.show(
    context,
    'Inicio de sesión exitoso',
    type: SnackBarType.success,
  );

 *Error:

  AppSnackBar.show(
    context,
    'Credenciales inválidas',
    type: SnackBarType.error,
);
y asi para warning, info
 * 
 */
