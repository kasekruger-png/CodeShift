import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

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
                shape: BoxShape.circle,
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