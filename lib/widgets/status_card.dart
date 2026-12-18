import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/network/error_message.dart';
import '../core/theme/app_theme.dart';
import '../models/health_status.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.state});
  final AsyncValue<HealthStatus> state;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    final (Color color, IconData icon, String title, String subtitle) =
    state.when(
      loading: () => (
      AppColors.steelLight,
      Icons.sync,
      'Checking…',
      'Contacting the server',
      ),
      error: (e, _) => (
      AppColors.danger,
      Icons.cloud_off_rounded,
      'Offline',
      describeError(e),
      ),
      data: (h) => h.isHealthy
          ? (
      AppColors.success,
      Icons.check_circle_rounded,
      'Connected',
      'Server is healthy',
      )
          : (
      AppColors.warning,
      Icons.warning_amber_rounded,
      'Degraded',
      'Status: ${h.status}',
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Column(
            key: ValueKey(title),
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: color.withValues(alpha:0.12),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: state.isLoading
                    ? SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: color,
                  ),
                )
                    : Icon(icon, size: 40, color: color),
              ),
              const SizedBox(height: 20),
              Text(title,
                  style: text.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(color: AppColors.steelLight),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
