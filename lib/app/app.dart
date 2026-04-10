import 'package:flutter/material.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/features/home/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.env});

  final AppEnv env;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: env.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: HomePage(env: env),
    );
  }
}
