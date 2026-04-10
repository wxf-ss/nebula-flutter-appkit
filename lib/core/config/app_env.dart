class AppEnv {
  const AppEnv({
    required this.name,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableDevTools,
    required this.apiVersion,
  });

  final String name;
  final String appName;
  final String apiBaseUrl;
  final bool enableDevTools;
  final String apiVersion;

  factory AppEnv.dev() {
    return AppEnv(
      name: const String.fromEnvironment('APP_ENV', defaultValue: 'dev'),
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Nebula AppKit Dev'),
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://dev-api.example.com'),
      enableDevTools: const String.fromEnvironment('ENABLE_DEV_TOOLS', defaultValue: 'true') == 'true',
      apiVersion: const String.fromEnvironment('API_VERSION', defaultValue: 'v1'),
    );
  }

  factory AppEnv.staging() {
    return AppEnv(
      name: const String.fromEnvironment('APP_ENV', defaultValue: 'staging'),
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Nebula AppKit Staging'),
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://staging-api.example.com'),
      enableDevTools: const String.fromEnvironment('ENABLE_DEV_TOOLS', defaultValue: 'true') == 'true',
      apiVersion: const String.fromEnvironment('API_VERSION', defaultValue: 'v1'),
    );
  }

  factory AppEnv.prod() {
    return AppEnv(
      name: const String.fromEnvironment('APP_ENV', defaultValue: 'prod'),
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Nebula AppKit'),
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.example.com'),
      enableDevTools: const String.fromEnvironment('ENABLE_DEV_TOOLS', defaultValue: 'false') == 'true',
      apiVersion: const String.fromEnvironment('API_VERSION', defaultValue: 'v1'),
    );
  }
}
