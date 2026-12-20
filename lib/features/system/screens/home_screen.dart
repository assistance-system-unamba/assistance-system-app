import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Bienvenido a UNAMBA', style: theme.textTheme.bodyMedium),
        Text(
          '¡Hola, Alex!',
          style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(20)),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Asistencia de hoy',
                style: theme.textTheme.titleMedium?.copyWith(color: colors.onPrimary),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ingreso', style: TextStyle(color: colors.onPrimary)),
                        Text(
                          '08:00',
                          style: theme.textTheme.headlineMedium?.copyWith(color: colors.onPrimary),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Salida', style: TextStyle(color: colors.onPrimary)),
                        Text(
                          '--:--',
                          style: theme.textTheme.headlineMedium?.copyWith(color: colors.onPrimary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Text('Ingreso registrado correctamente', style: TextStyle(color: colors.onPrimary)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text('Últimos registros', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        const Card(
          elevation: 0,
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.login),
                title: Text('Ingreso'),
                subtitle: Text('19 de diciembre'),
                trailing: Text('08:00'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('Salida'),
                subtitle: Text('18 de diciembre'),
                trailing: Text('17:00'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.login),
                title: Text('Ingreso'),
                subtitle: Text('18 de diciembre'),
                trailing: Text('07:55'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
