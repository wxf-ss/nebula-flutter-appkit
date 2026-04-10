import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/core/config/build_info.dart';
import 'package:nebula_flutter_appkit/core/utils/dev_logger.dart';
import 'package:nebula_flutter_appkit/features/debug_tools/dev_tools_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.env});

  final AppEnv env;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    DevLogger.log('Home page initialized env=${widget.env.name}');
  }

  @override
  Widget build(BuildContext context) {
    final bool showDevEntry = kDebugMode || widget.env.enableDevTools;

    return Scaffold(
      appBar: AppBar(title: Text(widget.env.appName)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Environment: ${widget.env.name}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('API: ${widget.env.apiBaseUrl}'),
            const SizedBox(height: 8),
            Text('Version: ${BuildInfo.appVersion}'),
            const SizedBox(height: 8),
            Text('Build Time: ${BuildInfo.buildTime}'),
            const SizedBox(height: 8),
            Text('Git SHA: ${BuildInfo.gitSha}'),
          ],
        ),
      ),
      floatingActionButton: showDevEntry
          ? FloatingActionButton.extended(
              onPressed: () {
                DevLogger.log('Open dev tools panel');
                Navigator.of(context).push(
                  MaterialPageRoute<DevToolsPage>(builder: (_) => DevToolsPage(env: widget.env)),
                );
              },
              label: const Text('DEV'),
              icon: const Icon(Icons.bug_report),
            )
          : null,
    );
  }
}
