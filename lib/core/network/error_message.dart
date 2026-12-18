import 'package:dio/dio.dart';

String describeError(Object error) {
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'The server took too long to respond.';
      case DioExceptionType.connectionError:
        return 'Cannot reach the server. Check the URL and Wi-Fi.';
      case DioExceptionType.badResponse:
        return 'Server responded with status ${error.response?.statusCode}.';
      default:
        return 'Unexpected network error.';
    }
  }
  return 'Something went wrong.';
}
