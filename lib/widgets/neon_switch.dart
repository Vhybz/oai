
import 'package:flutter/material.dart';

class NeonSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const NeonSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).colorScheme.primary,
      activeTrackColor: Theme.of(context).colorScheme.primary.withOpacity(0.5),
    );
  }
}
