import 'package:air_vault_flutter/service/health_service.dart';
import 'package:air_vault_flutter/service/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/health_status.dart';
import 'constants/app_constants.dart';
import 'network/api_client.dart';

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage());

final dioProvider = Provider<Dio>(
      (ref) => buildDio(ref.watch(tokenStorageProvider)),
);

final healthServiceProvider = Provider<HealthService>(
      (ref) => HealthService(ref.watch(dioProvider)),
);

final healthProvider = FutureProvider.autoDispose<HealthStatus>((ref) async {
  final result = await ref.watch(healthServiceProvider).check();
  // Proves Hive works: remember when the last successful check happened.
  await Hive.box<dynamic>(AppConstants.cacheBox).put(
    AppConstants.lastHealthKey,
    DateTime.now().toIso8601String(),
  );
  return result;
});
