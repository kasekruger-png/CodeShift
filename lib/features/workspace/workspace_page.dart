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
    final theme = Theme.of(context);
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