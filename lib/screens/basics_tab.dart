import 'package:flutter/material.dart';

class BasicsTab extends StatefulWidget {
  const BasicsTab({super.key});

  @override
  State<BasicsTab> createState() => _BasicsTabState();
}

class _BasicsTabState extends State<BasicsTab> {
  bool _showStack = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Visible & Invisible Widgets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(child: Text('Show Stack demo')),
              Switch(
                value: _showStack,
                onChanged: (value) => setState(() => _showStack = value),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Visibility(
            visible: _showStack,
            replacement: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Stack hidden (Visibility replacement).'),
            ),
            child: Container(
              height: 120,
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: colorScheme.secondaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.tertiary,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Stack + Positioned',
                        style: TextStyle(
                          color: colorScheme.onTertiary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Text Widget Styling',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'This is a very long text that will be truncated with ellipsis when it exceeds maxLines.',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              color: Colors.deepPurple,
              backgroundColor: Color(0x1A673AB7),
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationStyle: TextDecorationStyle.dashed,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Background, decoration, maxLines, overflow, size, and color are all customized here.',
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 24),
          const Text(
            'Images (Asset + Network)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/placeholder.png',
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    color: colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://picsum.photos/seed/flutter-training/300/120',
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 64,
                      alignment: Alignment.center,
                      color: colorScheme.surfaceContainerHighest,
                      child: const Text('Network image failed'),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'List Mapping (dynamic)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ..._demoTopics
              .map(
                (topic) => Card(
                  child: ListTile(
                    leading: Icon(topic.icon),
                    title: Text(topic.title),
                    subtitle: Text(topic.subtitle),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

final List<_DemoTopic> _demoTopics = <_DemoTopic>[
  const _DemoTopic(
    title: 'Stateless vs Stateful',
    subtitle: 'Stateless UI is static; Stateful updates using setState.',
    icon: Icons.sync,
  ),
  const _DemoTopic(
    title: 'Layout Widgets',
    subtitle: 'Column, Row, Stack, Container, SizedBox.',
    icon: Icons.view_quilt,
  ),
  const _DemoTopic(
    title: 'Input & Dialog',
    subtitle: 'TextEditingController, onSubmitted, showDialog.',
    icon: Icons.chat_bubble_outline,
  ),
];

class _DemoTopic {
  final String title;
  final String subtitle;
  final IconData icon;

  const _DemoTopic({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}
