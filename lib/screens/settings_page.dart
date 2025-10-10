import 'package:flutter/material.dart';
import '../services/api.dart';

class SettingsPage extends StatefulWidget {
  final String chatId;
  const SettingsPage({super.key, required this.chatId});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String selectedPair = 'BTCUSD';
  String selectedSignal = 'BUYSELL';

  final List<String> pairs = ['BTCUSD', 'ETHUSD', 'XAUUSD'];
  final List<String> timeframes = ['M1', 'M5', 'M15', 'H1', 'H4'];
  final List<String> modesList = ['A1', 'A2', 'B', 'C', 'D', 'E', 'F', 'G'];
  final List<String> sessionsList = ['TOKYO', 'LONDON', 'NEWYORK', 'SYDNEY'];

  List<String> selectedTimeframes = [];
  Map<String, bool> selectedModes = {};
  Map<String, bool> selectedSessions = {};

  @override
  void initState() {
    super.initState();
    for (var m in modesList) {
      selectedModes[m] = false;
    }
    for (var s in sessionsList) {
      selectedSessions[s] = false;
    }
  }

  void submitSettings() async {
    await sendSettingsToServer(
      chatId: widget.chatId,
      pair: selectedPair,
      timeframes: selectedTimeframes,
      signal: selectedSignal,
      modes: selectedModes,
      sessions: selectedSessions,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ تنظیمات ارسال شد')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('⚙️ تنظیمات سیگنال')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            DropdownButtonFormField<String>(
              value: selectedPair,
              items: pairs
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (val) => setState(() => selectedPair = val!),
              decoration: const InputDecoration(labelText: 'جفت‌ارز'),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: timeframes.map((tf) {
                final selected = selectedTimeframes.contains(tf);
                return FilterChip(
                  label: Text(tf),
                  selected: selected,
                  onSelected: (val) {
                    setState(() {
                      if (val) {
                        selectedTimeframes.add(tf);
                      } else {
                        selectedTimeframes.remove(tf);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedSignal,
              items: ['BUY', 'SELL', 'BUYSELL']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => selectedSignal = val!),
              decoration: const InputDecoration(labelText: 'نوع سیگنال'),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: modesList.map((m) {
                return FilterChip(
                  label: Text(m),
                  selected: selectedModes[m]!,
                  onSelected: (val) => setState(() => selectedModes[m] = val),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: sessionsList.map((s) {
                return FilterChip(
                  label: Text(s),
                  selected: selectedSessions[s]!,
                  onSelected: (val) =>
                      setState(() => selectedSessions[s] = val),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submitSettings,
              child: const Text('ارسال تنظیمات'),
            ),
          ],
        ),
      ),
    );
  }
}
