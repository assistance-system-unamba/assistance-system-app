import 'package:assistance_system_app/core/theme/app_theme.dart';
import 'package:assistance_system_app/features/auth/screens/login_screen.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Sistema de asistencia",
      theme: AppTheme.light,
      home: const LoginScreen(),
    );
  }
}
