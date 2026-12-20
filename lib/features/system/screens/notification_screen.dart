import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatefulWidget {
  final int unreadCount;

  const NotificationScreen({super.key, required this.unreadCount});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late bool _isRead;

  @override
  void initState() {
    super.initState();
    _isRead = widget.unreadCount == 0;
  }

  void _markAllAsRead() {
    setState(() => _isRead = true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return PopScope<bool>(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          Navigator.pop(context, _isRead);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notificaciones'),
          actions: [
            IconButton(
              tooltip: 'Marcar todas como leídas',
              onPressed: _isRead ? null : _markAllAsRead,
              icon: const Icon(Icons.done_all),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                elevation: 0,
                color: _isRead ? colors.surfaceContainerLow : colors.primaryContainer,
                child: const ListTile(
                  leading: Icon(Icons.check_circle_outline),
                  title: Text('Asistencia registrada'),
                  subtitle: Text('Tu ingreso se registró correctamente.\nHoy, 08:00'),
                  isThreeLine: true,
                ),
              ),
              Card(
                elevation: 0,
                color: _isRead ? colors.surfaceContainerLow : colors.primaryContainer,
                child: const ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Salida registrada'),
                  subtitle: Text('Tu salida se registró correctamente.\nAyer, 17:00'),
                  isThreeLine: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
