import 'package:http/http.dart' as http;
import 'dart:convert';

Future<void> sendSettingsToServer({
  required String chatId,
  required String pair,
  required List<String> timeframes,
  required String signal,
  required Map<String, bool> modes,
  required Map<String, bool> sessions,
}) async {
  final url = Uri.parse("http://178.63.171.244:5000/settings");

  final body = {
    "chat_id": chatId,
    "pair": pair,
    "timeframes": timeframes,
    "signal": signal,
    "modes": modes,
    "sessions": sessions,
  };

  try {
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      print("✅ پاسخ سرور: ${result['message']}");
    } else {
      print("❌ خطا در ارسال تنظیمات: ${response.statusCode}");
    }
  } catch (e) {
    print("❌ خطا در اتصال به سرور: $e");
  }
}
