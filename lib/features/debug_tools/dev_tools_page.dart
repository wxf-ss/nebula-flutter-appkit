import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/features/debug_tools/console/console_page.dart';
import 'package:nebula_flutter_appkit/features/debug_tools/test_panel/test_panel_page.dart';

class DevToolsPage extends StatelessWidget {
  const DevToolsPage({super.key, required this.env});

  final AppEnv env;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Developer Tools'),
          bottom: const TabBar(
            tabs: <Tab>[
              Tab(text: 'Console', icon: Icon(Icons.terminal)),
              Tab(text: 'Test Panel', icon: Icon(Icons.science)),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            const ConsolePage(),
            TestPanelPage(env: env),
          ],
        ),
      ),
    );
  }
}
