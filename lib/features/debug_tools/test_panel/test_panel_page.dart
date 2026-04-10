import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/core/utils/dev_logger.dart';

class TestPanelPage extends StatefulWidget {
  const TestPanelPage({super.key, required this.env});

  final AppEnv env;

  @override
  State<TestPanelPage> createState() => _TestPanelPageState();
}

class _TestPanelPageState extends State<TestPanelPage> {
  bool _loading = false;
  String _result = 'Ready';

  Future<void> _mockHealthCheck() async {
    setState(() {
      _loading = true;
      _result = 'Calling /health ...';
    });

    DevLogger.log('TestPanel: mock request start baseUrl=${widget.env.apiBaseUrl}');

    await Future<void>.delayed(const Duration(milliseconds: 900));

    final String response = '{"code":0,"message":"ok","data":{"status":"UP"}}';
    DevLogger.log('TestPanel: mock request success response=$response');

    setState(() {
      _loading = false;
      _result = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Current Env: ${widget.env.name}'),
          const SizedBox(height: 6),
          Text('API Base URL: ${widget.env.apiBaseUrl}'),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _loading ? null : _mockHealthCheck,
            icon: const Icon(Icons.play_arrow),
            label: Text(_loading ? 'Testing...' : 'Run Health Test'),
          ),
          const SizedBox(height: 12),
          const Text('Latest Result'),
          const SizedBox(height: 6),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black26),
              ),
              child: SingleChildScrollView(
                child: SelectableText(_result),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
