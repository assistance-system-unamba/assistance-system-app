import 'package:material_ui/material_ui.dart';

import '../../auth/entities/user.dart';

class ProfileScreen extends StatelessWidget {
  final User user;
  final VoidCallback onLogout;
  final bool isLoggingOut;

  const ProfileScreen({
    super.key,
    required this.user,
    required this.onLogout,
    required this.isLoggingOut,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Column(
          spacing: 8,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: colors.primaryContainer,
              child: Icon(Icons.person_outline, size: 56, color: colors.onPrimaryContainer),
            ),
            Text(
              'Alex Estudiante',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(user.email),
          ],
        ),
        const SizedBox(height: 28),
        Text('Información personal', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        const Card(
          elevation: 0,
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Nombres y apellidos'),
                subtitle: Text('Alex Estudiante'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.badge_outlined),
                title: Text('DNI'),
                subtitle: Text('12345678'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.phone_outlined),
                title: Text('Teléfono'),
                subtitle: Text('900000000'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('Información académica', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        const Card(
          elevation: 0,
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.tag),
                title: Text('Código de estudiante'),
                subtitle: Text('201227'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.email_outlined),
                title: Text('Correo institucional'),
                subtitle: Text('estudiante@unamba.edu.pe'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.school_outlined),
                title: Text('Facultad'),
                subtitle: Text('Ingeniería'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.computer_outlined),
                title: Text('Carrera profesional'),
                subtitle: Text('Ingeniería Informática y Sistemas'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text('Cuenta', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          elevation: 0,
          child: ListTile(
            leading: const Icon(Icons.admin_panel_settings_outlined),
            title: const Text('Roles asignados'),
            subtitle: Text(user.roles.join(', ')),
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: isLoggingOut ? null : onLogout,
          icon: const Icon(Icons.logout),
          label: Text(isLoggingOut ? 'Cerrando sesión...' : 'Cerrar sesión'),
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.error,
            minimumSize: const Size(0, 48),
            side: BorderSide(color: colors.error),
          ),
        ),
      ],
    );
  }
}
