import 'package:flutter/material.dart';
import '../services/api.dart';
import '../services/websocket_service.dart';

class SettingsPage extends StatefulWidget {
  final String chatId;
  const SettingsPage({super.key, required this.chatId});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final List<String> pairs = ['BTCUSD', 'ETHUSD', 'XAUUSD', 'EURUSD'];
  final List<String> timeframes = ['M1', 'M5', 'M15', 'H1', 'H4', 'D1'];
  final List<String> signals = ['BUY', 'SELL', 'BUYSELL'];
  final List<String> modes = ['A1', 'A2', 'B', 'C', 'D', 'E', 'F', 'G'];
  final List<String> sessions = ['TOKYO', 'LONDON', 'NEWYORK', 'SYDNEY'];

  String selectedPair = 'BTCUSD';
  String selectedSignal = 'BUYSELL';
  List<String> selectedTimeframes = [];
  Map<String, bool> selectedModes = {};
  Map<String, bool> selectedSessions = {};

  @override
  void initState() {
    super.initState();
    for (var m in modes) {
      selectedModes[m] = false;
    }
    for (var s in sessions) {
      selectedSessions[s] = false;
    }
    WebSocketService.listen((caption, imageBytes) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(caption),
          content: Image.memory(imageBytes),
        ),
      );
    });
  }

  void sendSettings() async {
    await sendSettingsToServer(
      chatId: widget.chatId,
      pair: selectedPair,
      timeframes: selectedTimeframes,
      signal: selectedSignal,
      modes: selectedModes,
      sessions: selectedSessions,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✅ تنظیمات ارسال شد")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تنظیمات سیگنال")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButton<String>(
              value: selectedPair,
              items: pairs.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (val) => setState(() => selectedPair = val!),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: timeframes.map((tf) {
                return FilterChip(
                  label: Text(tf),
                  selected: selectedTimeframes.contains(tf),
                  onSelected: (val) {
                    setState(() {
                      val ? selectedTimeframes.add(tf) : selectedTimeframes.remove(tf);
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: selectedSignal,
              items: signals.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => setState(() => selectedSignal = val!),
            ),
            const SizedBox(height: 10),
            const Text("مودها:"),
            Wrap(
              spacing: 10,
              children: modes.map((m) {
                return CheckboxListTile(
                  title: Text(m),
                  value: selectedModes[m],
                  onChanged: (val) => setState(() => selectedModes[m] = val!),
                );
              }).toList(),
            ),
            const Text("سشن‌ها:"),
            Wrap(
              spacing: 10,
              children: sessions.map((s) {
                return CheckboxListTile(
                  title: Text(s),
                  value: selectedSessions[s],
                  onChanged: (val) => setState(() => selectedSessions[s] = val!),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: sendSettings,
              child: const Text("ارسال تنظیمات"),
            ),
          ],
        ),
      ),
    );
  }
}
