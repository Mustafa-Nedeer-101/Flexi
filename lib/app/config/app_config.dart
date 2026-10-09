enum Flavor { dev, staging, prod }

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiUrl,
    this.enableLogging = false,
  });

  /// Reads values injected with `--dart-define-from-file`.
  factory AppConfig.fromEnvironment() {
    const flavorName = String.fromEnvironment('FLAVOR');
    const apiUrl = String.fromEnvironment('API_URL');
    const enableLogging = bool.fromEnvironment('ENABLE_LOGGING');

    if (flavorName.isEmpty || apiUrl.isEmpty) {
      throw StateError(
        'Missing config. Run with --dart-define-from-file=env/<flavor>.json',
      );
    }

    return AppConfig(
      flavor: Flavor.values.byName(flavorName),
      apiUrl: apiUrl,
      enableLogging: enableLogging,
    );
  }

  final Flavor flavor;
  final String apiUrl;
  final bool enableLogging;
}
