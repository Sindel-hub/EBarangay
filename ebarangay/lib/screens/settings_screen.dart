import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/accessibility_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Accessibility Options',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Consumer<AccessibilityProvider>(
                    builder: (context, accessibility, _) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Font Size',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Adjust text size for better readability',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(Icons.text_fields, size: 16),
                              Expanded(
                                child: Slider(
                                  value: accessibility.fontSize,
                                  min: 12,
                                  max: 24,
                                  divisions: 12,
                                  label: accessibility.fontSize.round().toString(),
                                  onChanged: (value) {
                                    accessibility.setFontSize(value);
                                  },
                                ),
                              ),
                              const Icon(Icons.text_fields, size: 32),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Consumer<AccessibilityProvider>(
            builder: (context, accessibility, _) {
              return Card(
                child: SwitchListTile(
                  title: const Text('High Contrast Mode'),
                  subtitle: const Text('Enhance visibility with higher contrast colors'),
                  value: accessibility.highContrast,
                  onChanged: (value) {
                    accessibility.toggleHighContrast();
                  },
                  secondary: const Icon(Icons.contrast),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Consumer<AccessibilityProvider>(
            builder: (context, accessibility, _) {
              return Card(
                child: SwitchListTile(
                  title: const Text('Text-to-Speech'),
                  subtitle: const Text('Enable voice reading for important content'),
                  value: accessibility.textToSpeech,
                  onChanged: (value) {
                    accessibility.toggleTextToSpeech();
                    if (value) {
                      accessibility.speak('Text to speech enabled');
                    }
                  },
                  secondary: const Icon(Icons.record_voice_over),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'About eBarangay',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'eBarangay',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Version 1.0.0',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'A local government appointment application designed for accessibility, making barangay services easy for everyone, especially PWD (Persons with Disabilities).',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.accessible,
                          color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Built with accessibility in mind',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
