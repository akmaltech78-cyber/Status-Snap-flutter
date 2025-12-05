
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:statussnap/app/theme_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSettingsSection(
              context,
              title: 'Appearance',
              tiles: [
                _buildThemeToggle(context),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              context,
              title: 'About',
              tiles: [
                _buildSettingsTile(
                  context,
                  icon: Icons.info_outline,
                  title: 'About StatusSnap',
                  subtitle: 'App version, and more',
                  onTap: () => _showAboutDialog(context),
                  semanticLabel: 'About StatusSnap',
                ),
                _buildSettingsTile(
                  context,
                  icon: Icons.shield_outlined,
                  title: 'Privacy Policy',
                  subtitle: 'Read our privacy policy',
                  onTap: () => _launchURL('https://example.com/privacy'), // Replace with your URL
                  semanticLabel: 'Privacy Policy',
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSettingsSection(
              context,
              title: 'Support',
              tiles: [
                _buildSettingsTile(
                  context,
                  icon: Icons.star_rate_outlined,
                  title: 'Rate App',
                  subtitle: 'Leave a review on the app store',
                  onTap: () => _launchURL('https://play.google.com/store/apps/details?id=com.statussnap.whatsappstatussaver'), // Replace with your app store link
                  semanticLabel: 'Rate App',
                ),
                _buildSettingsTile(
                  context,
                  icon: Icons.share_outlined,
                  title: 'Share App',
                  subtitle: 'Share this app with your friends',
                  onTap: () => _shareApp(context),
                  semanticLabel: 'Share App',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, {required String title, required List<Widget> tiles}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(children: tiles),
        ),
      ],
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return Semantics(
      label: 'Dark Mode toggle',
      value: isDarkMode ? 'On' : 'Off',
      child: ListTile(
        leading: Icon(
          isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: const Text('Dark Mode'),
        subtitle: const Text('Toggle between light and dark theme'),
        trailing: Switch(
          value: isDarkMode,
          onChanged: (value) => themeProvider.toggleTheme(),
          activeColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, {required IconData icon, required String title, String? subtitle, required VoidCallback onTap, required String semanticLabel}) {
    return Semantics(
      label: semanticLabel,
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle) : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'StatusSnap',
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2024 StatusSnap',
      applicationIcon: Image.asset('assets/images/logo.png', height: 60, semanticLabel: 'StatusSnap Logo'), // Add a logo
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 16.0),
          child: Text(
            'StatusSnap allows you to easily view, save, and share WhatsApp statuses. '
            'This app is not affiliated with WhatsApp Inc.',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      // Could not launch the URL
    }
  }

  void _shareApp(BuildContext context) {
    final box = context.findRenderObject() as RenderBox?;
    Share.share(
      'Check out StatusSnap! It lets you save and share WhatsApp statuses easily. Download it here: [Your App Link]', // Replace with your app link
      subject: 'StatusSnap - WhatsApp Status Saver',
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );
  }
}
