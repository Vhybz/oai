
import 'package:flutter/material.dart';
import 'package:oai/widgets/danger_button.dart';
import 'package:oai/widgets/neon_switch.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isSwitched = true;
  double _sliderValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTile(
            title: const Text('Enable Animations'),
            trailing: NeonSwitch(
              value: _isSwitched,
              onChanged: (value) {
                setState(() {
                  _isSwitched = value;
                });
              },
            ),
          ),
          const SizedBox(height: 24),
          const Text('AI Model Temperature'),
          Slider(
            value: _sliderValue,
            onChanged: (value) {
              setState(() {
                _sliderValue = value;
              });
            },
            activeColor: Theme.of(context).colorScheme.primary,
            inactiveColor: Theme.of(context).colorScheme.surface,
          ),
          const SizedBox(height: 24),
          ListTile(
            title: const Text('AI Model'),
            trailing: DropdownButton<String>(
              value: 'GPT-4',
              items: <String>['GPT-4', 'Gemini', 'Llama 3']
                  .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {},
            ),
          ),
          const SizedBox(height: 48),
          DangerButton(
            text: 'Clear Memory',
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
