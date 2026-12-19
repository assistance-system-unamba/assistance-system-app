import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_client.dart';
import '../entities/auth_session.dart';
import '../services/auth_service.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authService = AuthService(ApiClient.dio);

  bool _isLoading = false;
  AuthSession? _session;

  Future<void> _login(String email, String password) async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      final session = await _authService.login(email: email, password: password);

      if (!mounted) return;

      setState(() => _session = session);
    } on DioException catch (e) {
      if (!mounted) return;

      final data = e.response?.data;

      final message = data is Map && data['message'] is String
          ? data['message'] as String
          : 'No se pudo iniciar sesión';

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Respuesta inesperada del servidor')));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: _session != null
                  ? Text('Bienvenido ${_session!.user.email}')
                  : Column(
                      children: [
                        Text('Iniciar sesión', style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 32),
                        LoginForm(onSubmit: _login, isLoading: _isLoading),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
