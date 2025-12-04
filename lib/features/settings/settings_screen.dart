import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statussnap/app/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Dark Mode'),
            trailing: Consumer<ThemeProvider>(
              builder: (context, themeProvider, child) {
                return Switch(
                  value: themeProvider.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    themeProvider.toggleTheme();
                  },
                );
              },
            ),
          ),
          ListTile(
            title: const Text('About Us'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'StatusSnap',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2024 StatusSnap',
                children: [
                  const Text(
                      'StatusSnap is a simple app to view and save WhatsApp statuses.'),
                ],
              );
            },
          ),
          ListTile(
            title: const Text('Rate Us'),
            onTap: () async {
              // Replace with your app's store URL
              final url = Uri.parse('https://play.google.com/store');
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
          ),
          ListTile(
            title: const Text('Privacy Policy'),
            onTap: () async {
              // Replace with your privacy policy URL
              final url = Uri.parse('https://www.google.com');
              if (await canLaunchUrl(url)) {
                await launchUrl(url);
              }
            },
          ),
        ],
      ),
    );
  }
}
