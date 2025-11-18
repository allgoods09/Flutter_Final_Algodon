import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPage extends StatefulWidget {
  static const routeName = '/settings';
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String currency = 'PHP';
  bool showCents = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.poppins()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: currency,
              decoration: const InputDecoration(labelText: 'Default Currency'),
              items: [
                DropdownMenuItem(value: 'PHP', child: Text('PHP (₱)')),
                DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
              ],
              onChanged: (v) => setState(() => currency = v ?? 'PHP'),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Show cents'),
              value: showCents,
              onChanged: (v) => setState(() => showCents = v),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // In a full app you'd persist settings; here we just pop
                Navigator.of(context).pop();
              },
              child: const Text('Save Settings'),
            )
          ],
        ),
      ),
    );
  }
}
