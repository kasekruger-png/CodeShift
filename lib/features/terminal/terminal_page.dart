import 'package:flutter/material.dart';
import 'package:ai_coding_workstation/theme.dart';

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