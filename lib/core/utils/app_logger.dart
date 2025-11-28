import 'dart:developer';

class AppLogger {
  static void i(String message) => log("ℹ️ $message");
  static void e(String message) => log("🛑 $message");
}
