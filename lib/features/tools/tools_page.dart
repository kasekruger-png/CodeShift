import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

/// Tools page - displays available development tools and integrations
class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tools'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Development Tools',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 24),

            // Git status card
            _ToolCard(
              title: 'Git Integration',
              subtitle: 'Repository management',
              icon: Icons.code_merge,
              color: Color(0xFF007AFF),
              onTap: () {
                // Open git operations
              },
            ),
            const SizedBox(height: 16),

            // FreeLLMAPI card
            _ToolCard(
              title: 'FreeLLMAPI',
              subtitle: 'AI model management',
              icon: Icons.smart_toy,
              color: Color(0xFF7C3AED),
              onTap: () {
                // Open FreeLLMAPI settings
              },
            ),
            const SizedBox(height: 16),

            // Antigravity card
            _ToolCard(
              title: 'Antigravity',
              subtitle: 'Collaborating agent',
              icon: Icons.cloud,
              color: Color(0xFFEC4899),
              onTap: () {
                // Open Antigravity settings
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper widget for tool cards
class _ToolCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _ToolCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8E8E8E),
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              InkWell(
                onTap: onTap,
                child: const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF8E8E8E)),
              ),
          ],
        ),
      ),
    );
  }
}