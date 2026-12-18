class HealthStatus {
  const HealthStatus({required this.status, this.version});

  final String status;
  final String? version;

  bool get isHealthy {
    final s = status.toLowerCase();
    return s == 'ok' || s == 'healthy' || s == 'up';
  }

  factory HealthStatus.fromJson(Map<String, dynamic> json) => HealthStatus(
    status: (json['status'] ?? 'unknown').toString(),
    version: json['version']?.toString(),
  );
}
