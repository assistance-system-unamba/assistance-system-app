import 'package:material_ui/material_ui.dart';
import 'package:barcode_widget/barcode_widget.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            spacing: 20,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  spacing: 12,
                  children: [
                    Icon(Icons.school_outlined, color: colors.onPrimary, size: 40),
                    Text(
                      'UNAMBA',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'CARNET DIGITAL UNIVERSITARIO',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelMedium?.copyWith(color: colors.onPrimary),
                    ),
                    const Divider(color: Colors.white30),
                    CircleAvatar(
                      radius: 48,
                      backgroundColor: colors.primaryContainer,
                      child: Icon(Icons.person_outline, size: 56, color: colors.onPrimaryContainer),
                    ),
                    Text(
                      'Alex Estudiante',
                      style: theme.textTheme.titleLarge?.copyWith(color: colors.onPrimary),
                    ),
                    Text(
                      'Ingeniería Informática y Sistemas',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.onPrimary),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: BarcodeWidget(
                        barcode: Barcode.code128(),
                        data: '71292755',
                        width: double.infinity,
                        height: 90,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Presenta tu carnet digital para registrar tu asistencia.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
