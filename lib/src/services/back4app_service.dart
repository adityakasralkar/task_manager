import 'package:parse_server_sdk_flutter/parse_server_sdk_flutter.dart';
import '../../secrets.dart';


class Back4AppService {
  static Future<void> initialize() async {
    await Parse().initialize(
      Back4AppSecrets.applicationId,
      Back4AppSecrets.serverUrl,
      clientKey: Back4AppSecrets.clientKey,
      autoSendSessionId: true,
      debug: true, // enables logs in console
    );
  }

  /// Test if the server is reachable
  static Future<bool> testConnection() async {
    final response = await Parse().healthCheck();

    if (response.success) {
      print("🔥 Back4App connected successfully!");
      return true;
    } else {
      print("❌ Back4App connection failed: ${response.error?.message}");
      return false;
    }
  }
}
