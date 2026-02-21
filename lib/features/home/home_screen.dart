
import 'package:flutter/material.dart';
import 'package:oai/features/chat/chat_screen.dart';
import 'package:oai/features/profile/profile_screen.dart';
import 'package:oai/features/settings/settings_screen.dart';
import 'package:oai/widgets/feature_card.dart';
import 'package:oai/widgets/neon_search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Welcome, User',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            icon: const Icon(Icons.person),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const NeonSearchBar(),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  FeatureCard(
                    icon: Icons.chat,
                    title: 'Chat',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const ChatScreen()),
                      );
                    },
                  ),
                  const FeatureCard(
                    icon: Icons.voice_chat,
                    title: 'Voice',
                  ),
                  const FeatureCard(
                    icon: Icons.memory,
                    title: 'Memory',
                  ),
                  FeatureCard(
                    icon: Icons.settings,
                    title: 'Settings',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const SettingsScreen()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.add),
        shape: const CircleBorder(),
        elevation: 8,
        highlightElevation: 16,
      ),
    );
  }
}
