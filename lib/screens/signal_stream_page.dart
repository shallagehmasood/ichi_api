import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SignalStreamPage extends StatefulWidget {
  const SignalStreamPage({super.key});

  @override
  State<SignalStreamPage> createState() => _SignalStreamPageState();
}

class _SignalStreamPageState extends State<SignalStreamPage> {
  final TextEditingController chatIdController = TextEditingController();
  WebSocketChannel? channel;
  bool connected = false;
  List<String> messages = [];
  List<Map<String, dynamic>> receivedImages = [];

  void connectToWebSocket() {
    final chatId = chatIdController.text.trim();
    if (chatId.isEmpty) return;

    channel = WebSocketChannel.connect(
      Uri.parse("ws://178.63.171.244:5000/ws/$chatId"),
    );

    channel!.stream.listen(
      (message) {
        try {
          final decoded = jsonDecode(message);
          if (decoded['type'] == 'image') {
            final caption = decoded['caption'];
            final base64Image = decoded['data'];
            final bytes = base64Decode(base64Image);
            setState(() {
              receivedImages.insert(0, {'caption': caption, 'bytes': bytes});
            });
          } else {
            setState(() {
              messages.insert(0, message);
            });
          }
        } catch (_) {
          setState(() {
            messages.insert(0, message);
          });
        }
      },
      onDone: () {
        setState(() => connected = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⛔ اتصال قطع شد")),
        );
      },
      onError: (error) {
        setState(() => connected = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ خطا: $error")),
        );
      },
    );

    setState(() => connected = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📡 دریافت سیگنال')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: chatIdController,
              decoration: const InputDecoration(labelText: 'chat_id'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: connected ? null : connectToWebSocket,
              child: const Text('اتصال'),
            ),
            ElevatedButton(
              onPressed: () {
                final chatId = chatIdController.text.trim();
                if (chatId.isNotEmpty) {
                  Navigator.pushNamed(context, '/settings',
                      arguments: {"chat_id": chatId});
                }
              },
              child: const Text('تنظیمات سیگنال'),
            ),
            const Divider(),
            Expanded(
              child: ListView(
                children: [
                  ...receivedImages.map((img) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(img['caption'],
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          Image.memory(img['bytes'] as Uint8List),
                          const Divider(),
                        ],
                      )),
                  ...messages.map((msg) => ListTile(title: Text(msg))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
