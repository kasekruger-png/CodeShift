import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

/// Agents page - displays available agents (Claude Code, Antigravity) and their status
class AgentsPage extends StatelessWidget {
  const AgentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Agents'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Agents',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 24),

            // Claude Code card
            _AgentCard(
              title: 'Claude Code',
              subtitle: 'Primary coding agent',
              status: 'Available',
              color: Color(0xFF007AFF),
              icon: Icons.code,
              onTap: () {
                // Open Claude Code integration
              },
            ),
            const SizedBox(height: 16),

            // Antigravity card
            _AgentCard(
              title: 'Antigravity',
              subtitle: 'Collaborating development agent',
              status: 'Connected',
              color: Color(0xFF7C3AED),
              icon: Icons.cloud,
              onTap: () {
                // Open Antigravity integration
              },
            ),
            const SizedBox(height: 24),

            // Agent collaboration status
            const Text(
              'Agent Coordination',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 12),
            _CollabCard(
              leftTitle: 'Claude Code',
              leftStatus: 'Coding',
              rightTitle: 'Antigravity',
              rightStatus: 'Syncing models',
              leftColor: Color(0xFF007AFF),
              rightColor: Color(0xFF7C3AED),
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper widget for agent cards
class _AgentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String status;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;

  const _AgentCard({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.color,
    required this.icon,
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
                child: const Text(
                  'Open',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF007AFF),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Helper widget for collaboration card
class _CollabCard extends StatelessWidget {
  final String leftTitle;
  final String leftStatus;
  final String rightTitle;
  final String rightStatus;
  final Color leftColor;
  final Color rightColor;

  const _CollabCard({
    required this.leftTitle,
    required this.leftStatus,
    required this.rightTitle,
    required this.rightStatus,
    required this.leftColor,
    required this.rightColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Left side
            Expanded(
              child: _CollabSpot(
                title: leftTitle,
                status: leftStatus,
                color: leftColor,
              ),
            ),
            const SizedBox(width: 8),
            // Right side
            Expanded(
              child: _CollabSpot(
                title: rightTitle,
                status: rightStatus,
                color: rightColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CollabSpot extends StatelessWidget {
  final String title;
  final String status;
  final Color color;

  const _CollabSpot({
    required this.title,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            title,
            style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: color,
        )),
        const SizedBox(height: 2),
        Text(
          status,
          style: TextStyle(
            fontSize: 11,
            color: Color(0xFF8E8E8E),
          ),
        ),
      ],
    );
  }
}