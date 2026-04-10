class BuildInfo {
  static const String appVersion = String.fromEnvironment('APP_VERSION', defaultValue: '1.0.0+1');
  static const String buildTime = String.fromEnvironment('BUILD_TIME', defaultValue: 'local');
  static const String gitSha = String.fromEnvironment('GIT_SHA', defaultValue: 'unknown');
}
