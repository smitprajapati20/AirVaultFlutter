import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/providers.dart';
import '../../../widgets/info_tile.dart';
import '../../../widgets/status_card.dart';

class HealthScreen extends ConsumerWidget {
  const HealthScreen({super.key});

  String _lastChecked(BuildContext context) {
    final raw = Hive.box<dynamic>(AppConstants.cacheBox)
        .get(AppConstants.lastHealthKey) as String?;
    if (raw == null) return 'Never';
    final dt = DateTime.tryParse(raw)?.toLocal();
    if (dt == null) return 'Unknown';
    return TimeOfDay.fromDateTime(dt).format(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final health = ref.watch(healthProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Industrial Core')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            StatusCard(state: health),
            const SizedBox(height: 16),
            const InfoTile(
              icon: Icons.dns_rounded,
              label: 'API ENDPOINT',
              value: AppConstants.apiBaseUrl,
            ),
            const SizedBox(height: 12),
            const InfoTile(
              icon: Icons.storage_rounded,
              label: 'LOCAL DATABASE',
              value: 'Ready',
            ),
            const SizedBox(height: 12),
            InfoTile(
              icon: Icons.schedule_rounded,
              label: 'LAST SUCCESSFUL CHECK',
              value: _lastChecked(context),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed:
              health.isLoading ? null : () => ref.invalidate(healthProvider),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Run health check'),
            ),
          ],
        ),
      ),
    );
  }
}
