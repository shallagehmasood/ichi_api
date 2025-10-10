import 'package:flutter/material.dart';
import 'settings_page.dart';
import '../services/websocket_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final chatIdController = TextEditingController();

  void connectWebSocket() {
    final chatId = chatIdController.text.trim();
    if (chatId.isNotEmpty) {
      WebSocketService.connect(chatId);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SettingsPage(chatId: chatId),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ورود")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: chatIdController,
              decoration: const InputDecoration(labelText: "Chat ID"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: connectWebSocket,
              child: const Text("اتصال و ادامه"),
            ),
          ],
        ),
      ),
    );
  }
}
