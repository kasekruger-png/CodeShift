import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

/// Settings page - provider configuration, model settings, workspace settings
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Application Settings',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 24),

            // Provider configuration section
            _SettingsSection(
              title: 'AI Providers',
              icon: Icons.smart_toy,
              children: [
                _SettingTile(
                  title: 'FreeLLMAPI',
                  subtitle: 'http://127.0.0.1:31415/v1',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF8E8E8E)),
                  onTap: () {
                    // Open FreeLLMAPI configuration
                  },
                ),
                _SettingTile(
                  title: 'Claude Code (ECC)',
                  subtitle: 'Antigravity integration',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF8E8E8E)),
                  onTap: () {
                    // Open Claude Code configuration
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Model settings section
            _SettingsSection(
              title: 'Model Settings',
              icon: Icons.model_training,
              children: [
                _SettingTile(
                  title: 'Default Model',
                  subtitle: 'auto (router picks best available)',
                  trailing: const Icon(Icons.arrow_drop_down, size: 16, color: Color(0xFF8E8E8E)),
                  onTap: () {
                    // Open model selection
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Workspace settings section
            _SettingsSection(
              title: 'Workspace',
              icon: Icons.folder,
              children: [
                _SettingTile(
                  title: 'Workspace Path',
                  subtitle: '/Users/owner/projects',
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF8E8E8E)),
                  onTap: () {
                    // Open workspace path selection
                  },
                ),
                _SettingTile(
                  title: 'Auto-Save',
                  subtitle: 'Enabled',
                  trailing: const Switch(
                    value: true,
                    activeColor: Color(0xFF007AFF),
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Settings section widget
class _SettingsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.cardColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Color(0xFF007AFF).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Color(0xFF007AFF), size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

/// Settings tile widget
class _SettingTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.cardColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFFFFFFFF),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 11,
            color: Color(0xFF8E8E8E),
          ),
        ),
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }
}