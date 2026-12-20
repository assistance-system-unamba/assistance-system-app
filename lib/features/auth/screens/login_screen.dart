import 'package:assistance_system_app/features/system/screens/system_screen.dart';
import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_client.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../services/auth_service.dart';
import '../widgets/login_form.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _authService = AuthService(dio: ApiClient.dio);
  bool _isLoading = false;

  Future<void> _login(String email, String password) async {

    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      
      final session = await _authService.login(email: email,password: password,);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SystemScreen(session: session),
        ),
      );
    } on DioException catch (e) {
      if (!mounted) return;

      final data = e.response?.data;

      final message = data is Map && data['message'] is String
          ? data['message'] as String
          : 'No se pudo iniciar sesión';

      AppSnackBar.show(context, message, type: SnackBarType.error);
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.show(
        context,
        'Respuesta inesperada del servidor',
        type: SnackBarType.error,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _openRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RegisterScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.school_outlined,
                      size: 60,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    '¡Bienvenido!',
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sistema de asistencia · UNAMBA',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 32),
                  LoginForm(
                    onSubmit: _login,
                    isLoading: _isLoading,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('¿Aún no tienes cuenta?'),
                      TextButton(
                        onPressed: _isLoading ? null : _openRegister,
                        child: const Text('Regístrate'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}