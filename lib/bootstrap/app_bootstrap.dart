import 'package:flutter/widgets.dart';
import 'package:nebula_flutter_appkit/app/app.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';
import 'package:nebula_flutter_appkit/core/utils/dev_logger.dart';

Future<void> appBootstrap(AppEnv env) async {
  WidgetsFlutterBinding.ensureInitialized();
  DevLogger.log('Bootstrapping app with env=${env.name} api=${env.apiBaseUrl}');
  runApp(MyApp(env: env));
}
