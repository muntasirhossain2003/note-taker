import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = context.watch<SettingsProvider>();
    final fontSize = settingsProvider.fontSize;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: TextStyle(fontSize: fontSize + 4),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Theme Section
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appearance',
                    style: TextStyle(
                      fontSize: fontSize + 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dark Mode',
                        style: TextStyle(fontSize: fontSize),
                      ),
                      Switch(
                        value: settingsProvider.isDarkMode,
                        onChanged: (_) => settingsProvider.toggleTheme(),
                      ),
                    ],
                  ),
                  const Divider(height: 32),
                  Text(
                    'Font Size',
                    style: TextStyle(
                      fontSize: fontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'A',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: fontSize,
                          min: 10.0,
                          max: 50.0,
                          divisions: 40,
                          label: fontSize.round().toString(),
                          onChanged: (value) {
                            settingsProvider.setFontSize(value);
                          },
                        ),
                      ),
                      Text(
                        'A',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  Center(
                    child: Text(
                      'Preview Text (${fontSize.round()}pt)',
                      style: TextStyle(fontSize: fontSize),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          // App Info Section
          // Card(
          //   child: Padding(
          //     padding: const EdgeInsets.all(16),
          //     child: Column(
          //       crossAxisAlignment: CrossAxisAlignment.start,
          //       children: [
          //         Text(
          //           'About',
          //           style: TextStyle(
          //             fontSize: fontSize + 2,
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //         const SizedBox(height: 16),
          //         _InfoRow(
          //           label: 'App Name',
          //           value: 'Notes App',
          //           fontSize: fontSize,
          //         ),
          //         const SizedBox(height: 12),
          //         _InfoRow(
          //           label: 'Version',
          //           value: '1.0.0',
          //           fontSize: fontSize,
          //         ),
          //         const SizedBox(height: 12),
          //         _InfoRow(
          //           label: 'Database',
          //           value: 'Sembast',
          //           fontSize: fontSize,
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final double fontSize;

  const _InfoRow({
    required this.label,
    required this.value,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
