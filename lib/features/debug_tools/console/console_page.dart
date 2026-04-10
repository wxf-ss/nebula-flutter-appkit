import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/core/utils/dev_logger.dart';

class ConsolePage extends StatefulWidget {
  const ConsolePage({super.key});

  @override
  State<ConsolePage> createState() => _ConsolePageState();
}

class _ConsolePageState extends State<ConsolePage> {
  @override
  Widget build(BuildContext context) {
    final List<String> logs = DevLogger.logs;
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: <Widget>[
              FilledButton(
                onPressed: () => setState(() {}),
                child: const Text('Refresh'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {
                  DevLogger.clear();
                  setState(() {});
                },
                child: const Text('Clear'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: logs.length,
            itemBuilder: (BuildContext context, int index) {
              return SelectableText(logs[index]);
            },
          ),
        ),
      ],
    );
  }
}
