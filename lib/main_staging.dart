import 'package:nebula_flutter_appkit/bootstrap/app_bootstrap.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';

Future<void> main() async {
  await appBootstrap(AppEnv.staging());
}
