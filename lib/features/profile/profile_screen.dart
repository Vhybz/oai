
import 'package:flutter/material.dart';
import 'package:oai/features/auth/login_screen.dart';
import 'package:oai/widgets/glowing_avatar.dart';
import 'package:oai/widgets/neon_button.dart';
import 'package:oai/widgets/neon_text_field.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const GlowingAvatar(
              imageUrl: 'https://example.com/avatar.png', // Replace with a real image URL
            ),
            const SizedBox(height: 32),
            const NeonTextField(
              hintText: 'Username',
              initialValue: 'CyberpunkUser',
            ),
            const SizedBox(height: 16),
            const NeonTextField(
              hintText: 'Email',
              initialValue: 'user@example.com',
            ),
            const SizedBox(height: 32),
            NeonButton(
              text: 'Logout',
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
