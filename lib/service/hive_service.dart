import 'package:hive_flutter/hive_flutter.dart';
import '../core/constants/app_constants.dart';

class HiveService {
  HiveService._();

  static Future<void> init() async {
    await Hive.initFlutter(); // uses the app's documents directory
    await Hive.openBox<dynamic>(AppConstants.settingsBox);
    await Hive.openBox<dynamic>(AppConstants.cacheBox);
  }
}
