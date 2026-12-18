import 'package:dio/dio.dart';
import '../core/constants/app_constants.dart';
import '../models/health_status.dart';

class HealthService {
  HealthService(this._dio);
  final Dio _dio;

  Future<HealthStatus> check() async {
    final res = await _dio.get<Map<String, dynamic>>(AppConstants.healthPath);
    return HealthStatus.fromJson(res.data ?? const {});
  }
}
