// Hand-written (listed in .openapi-generator-ignore).

/// The API environment a client talks to. An access token works only in the environment that issued it.
enum RoamifyEnvironment {
  /// `https://api.getroamify.com` (the default).
  production('https://api.getroamify.com'),

  /// `https://api-dev.getroamify.com`.
  development('https://api-dev.getroamify.com');

  const RoamifyEnvironment(this.baseUrl);

  /// The environment's base URL.
  final String baseUrl;

  /// Parses `production` or `development` (for example from configuration); throws [ArgumentError] otherwise.
  static RoamifyEnvironment parse(String name) {
    for (final value in values) {
      if (value.name == name.trim().toLowerCase()) return value;
    }
    throw ArgumentError.value(name, 'environment', 'Unknown Roamify environment; use production or development');
  }
}
