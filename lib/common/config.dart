import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get apiUrl => dotenv.get('API_BASE_URL');
  static String get appName => dotenv.get('APP_NAME');
}