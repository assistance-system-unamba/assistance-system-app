import 'package:material_ui/material_ui.dart';

import '../../../core/network/api_client.dart';
import '../../../core/widgets/app_snack_bar.dart';
import '../../auth/entities/auth_session.dart';
import '../../auth/screens/login_screen.dart';
import '../../auth/services/auth_service.dart';
import '../widgets/notification_button.dart';
import 'home_screen.dart';
import 'card_screen.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';

class SystemScreen extends StatefulWidget {
  final AuthSession session;

  const SystemScreen({super.key, required this.session});

  @override
  State<SystemScreen> createState() => _SystemScreenState();
}

class _SystemScreenState extends State<SystemScreen> {
  final _authService = AuthService(dio: ApiClient.dio);

  int _selectedIndex = 0;
  bool _isLoggingOut = false;
  int _unreadNotifications = 2;

  final _titles = const ['Inicio', 'Carnet', 'Perfil'];

  Future<void> _logout() async {
    if (_isLoggingOut) return;

    setState(() => _isLoggingOut = true);

    try {
      await _authService.logout(widget.session.refreshToken);

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.show(context, 'No se pudo cerrar sesión', type: SnackBarType.error);
    } finally {
      if (mounted) {
        setState(() => _isLoggingOut = false);
      }
    }
  }

  Future<void> _openNotifications() async {
    final allRead = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => NotificationScreen(unreadCount: _unreadNotifications)),
    );

    if (!mounted) return;

    if (allRead == true) {
      setState(() => _unreadNotifications = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: [
          NotificationButton(count: _unreadNotifications, onPressed: _openNotifications),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            const HomeScreen(),
            const CardScreen(),
            ProfileScreen(
              user: widget.session.user,
              onLogout: _logout,
              isLoggingOut: _isLoggingOut,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'Carnet',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}
