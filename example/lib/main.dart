import 'package:bangla_kit/bangla_kit.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BanglaKitDemoApp());
}

class BanglaKitDemoApp extends StatefulWidget {
  const BanglaKitDemoApp({super.key});

  @override
  State<BanglaKitDemoApp> createState() => _BanglaKitDemoAppState();
}

class _BanglaKitDemoAppState extends State<BanglaKitDemoApp> {
  bool _bangla = true;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('bangla_kit Demo'),
          actions: <Widget>[
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: BanglaLanguageSwitch(
                isBangla: _bangla,
                onChanged: (bool v) => setState(() => _bangla = v),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            ListTile(
              title: const Text('Indian Currency'),
              trailing: IndianCurrencyText(
                125000,
                bangla: _bangla,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            ListTile(
              title: const Text('Compact'),
              trailing: IndianCurrencyText(
                125000,
                compact: true,
                bangla: _bangla,
              ),
            ),
            ListTile(
              title: const Text('Number to Words'),
              subtitle: Text(
                _bangla
                    ? BanglaNumberWords.toBanglaCurrency(1500)
                    : BanglaNumberWords.toIndianEnglishCurrency(1500),
              ),
            ),
            ListTile(
              title: const Text('Date & Time'),
              subtitle: Text(
                '${BanglaDate.formatWeekdayDate(now, bangla: _bangla)} • '
                '${BanglaDate.formatTime(now, bangla: _bangla)}',
              ),
            ),
            ListTile(
              title: const Text('Job Deadline Chip'),
              trailing: BanglaDeadlineChip(
                deadline: now.add(const Duration(days: 2)),
                now: now,
                bangla: _bangla,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
