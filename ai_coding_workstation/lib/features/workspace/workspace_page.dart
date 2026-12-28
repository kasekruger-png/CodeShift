import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

/// Workspace page - displays current project, recent projects, files, and agent tasks
class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workspace'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current project card
            Card(
              color: theme.cardColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Current Project',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF8E8E8E),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'ai_coding_workstation',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w300,
                        color: Color(0xFFFFFFFF),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'last modified: Today at 2:30 PM',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF8E8E8E),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Recent projects section
            const Text(
              'Recent Projects',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: 5,
                itemBuilder: (context, index) => Card(
                  color: theme.cardColor,
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.folder, color: Color(0xFF8E8E8E)),
                    title: const Text(
                      'project_alpha',
                      style: TextStyle(color: Color(0xFFFFFFFF)),
                    ),
                    trailing: Text(
                      '2d',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF8E8E8E),
                      ),
                    ),
                    onTap: () {
                      // Navigate to project
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Agent tasks section
            const Text(
              'Agent Tasks',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 12),
            _buildAgentTaskCard(context, 'Claude Code', 'Generating module structure', '40% complete'),
            _buildAgentTaskCard(context, 'Antigravity', 'Syncing model list', '100% complete'),
          ],
        ),
      ),
    );
  }

  Widget _buildAgentTaskCard(BuildContext context, String agent, String task, String progress) {
    final color = Color(0xFF007AFF);
    return Card(
      color: theme.cardColor,
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  agent,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                const Spacer(),
                Text(
                  progress,
                  style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            LinearProgressIndicator(
              value: _parseProgress(progress),
              backgroundColor: Color(0xFF3A3A3E),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ],
        ),
      ),
    );
  }

  double _parseProgress(String progress) {
    if (progress.endsWith('%')) {
      return double.tryParse(progress.replaceAll('%', '')) / 100 ?? 0.0;
    }
    return 0.0;
  }
}

/// Terminal page - terminal interface with command history
class TerminalPage extends StatelessWidget {
  const TerminalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terminal'),
        automaticallyImplyLeading: false,
      ),
      body: ColoredBox(
        color: const Color(0xFF000000),
        child: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Terminal header area
              Text(
                'Welcome to your iOS Terminal',
                style: TextStyle(
                  color: Color(0xFF8E8E8E),
                  fontSize: 13,
                ),
              ),
              SizedBox(height: 24),

              // Output area placeholder
              Expanded(
                child: Center(
                  child: Text(
                    'Terminal output area\n\nCommands will appear here\n\nUse hardware keyboard for input',
                    style: TextStyle(
                      color: Color(0xFF666666),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
          ),
        ),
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

/// Models page - displays connected providers and available models
class ModelsPage extends StatelessWidget {
  const ModelsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Models'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'AI Models',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 24),

            // FreeLLMAPI section
            _ProviderSection(
              title: 'FreeLLMAPI',
              providerId: 'freellmapi',
              modelCount: 391,
              availableCount: 88,
              onConnect: () {
                // Test FreeLLMAPI connection
              },
            ),
            const SizedBox(height: 24),

            // Available models summary
            const Text(
              'Available Models (88)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFFFFFF),
              ),
            ),
            const SizedBox(height: 12),
            // Would show grid of model cards
          ],
        ),
      ),
    );
  }
}

/// Provider section widget
class _ProviderSection extends StatelessWidget {
  final String title;
  final String providerId;
  final int modelCount;
  final int availableCount;
  final VoidCallback? onConnect;

  const _ProviderSection({
    required this.title,
    required this.providerId,
    required this.modelCount,
    required this.availableCount,
    required this.onConnect,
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
            // Provider indicator circle
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Color(0xFF007AFF),
                shape: BoxDecoration(shape: BoxShape.circle).copyWith(
                  border: Border.all(color: theme.cardColor, width: 2),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Provider info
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
                    '$availableCount of $modelCount models available',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8E8E8E),
                    ),
                  ),
                ],
              ),
            ),
            // Connect button
            if (onConnect != null)
              TextButton(
                onPressed: onConnect,
                child: const Text('Connect'),
              ),
          ],
        ),
      ),
    );
  }
}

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
                  trailing: const DropdownButton<String>(
                    icon: Icon(Icons.arrow_drop_down, color: Color(0xFF8E8E8E)),
                    style: TextStyle(color: Color(0xFFFFFFFF)),
                    underline: Off(),
                    items: [
                      DropdownMenuItem(value: 'auto', child: Text('auto')),
                      DropdownMenuItem(value: 'claude-opus-4-5', child: Text('Claude Opus 4.5')),
                      DropdownMenuItem(value: 'gpt-4o', child: Text('GPT-4o')),
                    ],
                  ),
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