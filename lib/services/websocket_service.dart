import 'dart:convert';
import 'dart:typed_data';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  static WebSocketChannel? _channel;
  static Function(String caption, Uint8List imageBytes)? _onImageReceived;

  static void connect(String chatId) {
    _channel = WebSocketChannel.connect(
      Uri.parse("ws://178.63.171.244:5000/ws/$chatId"),
    );
    _channel!.stream.listen((message) {
      final data = jsonDecode(message);
      if (data['type'] == 'image') {
        final caption = data['caption'];
        final imageBytes = base64Decode(data['data']);
        _onImageReceived?.call(caption, imageBytes);
      }
    });
  }

  static void listen(Function(String caption, Uint8List imageBytes) callback) {
    _onImageReceived = callback;
  }
}
