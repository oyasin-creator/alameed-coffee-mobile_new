/// Build-time environment flavours.
///
/// Read at startup via `--dart-define=ENV=dev|staging|prod` (default: `dev`).
/// Use [Env.current] anywhere you need to branch on environment; prefer
/// [Env.apiBaseUrl] over hard-coded URLs in data sources.
enum Env {
  dev,
  staging,
  prod;

  /// Resolves the active env from the `ENV` dart-define. Defaults to [dev].
  static Env get current {
    const raw = String.fromEnvironment('ENV', defaultValue: 'dev');
    return switch (raw.toLowerCase()) {
      'prod' || 'production' => Env.prod,
      'staging' || 'stage'   => Env.staging,
      _                      => Env.dev,
    };
  }

  /// Base URL for the REST API for this flavour.
  String get apiBaseUrl => switch (this) {
        Env.dev     => 'https://api.dev.alameedcoffee.com/v1',
        Env.staging => 'https://api.staging.alameedcoffee.com/v1',
        Env.prod    => 'https://api.alameedcoffee.com/v1',
      };

  /// When `true` verbose network logging + the `/dev/gallery` route are enabled.
  bool get isDebug => this != Env.prod;
}
