import 'package:material_ui/material_ui.dart';

class NotificationButton extends StatelessWidget {
  final int count;
  final VoidCallback onPressed;

  const NotificationButton({super.key, required this.count, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Notificaciones',
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.notifications_outlined),
      ),
    );
  }
}
