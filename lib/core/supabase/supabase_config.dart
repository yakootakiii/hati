import 'package:flutter/foundation.dart';

/// Supabase connection details, supplied at build time.
///
/// Passed with `--dart-define-from-file=.env` so no key is ever committed and
/// nothing has to be read from disk at runtime. The publishable key is safe to
/// ship in a client build — RLS is what protects the data, not the key.
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment('SUPABASE_URL');

  /// Newer projects issue a `sb_publishable_…` key; older ones call the same
  /// thing the anon key. Either env var works.
  static const String _publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );
  static const String _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static String get publishableKey =>
      _publishableKey.isNotEmpty ? _publishableKey : _anonKey;

  /// Callback for Google sign-in, verification and password reset. Supabase
  /// must allow this exact URL under Authentication → URL Configuration.
  static String get authRedirect {
    if (!kIsWeb) return 'com.hati.hati://auth-callback';
    final page = Uri.base;
    if (page.host == 'localhost' ||
        page.host == '127.0.0.1' ||
        page.host == '::1') {
      // Web routes live in the fragment. Keep the preview's origin and mount
      // path, and drop the route and any previous OAuth query parameters.
      return Uri(
        scheme: page.scheme,
        host: page.host,
        port: page.port,
        path: page.path.isEmpty ? '/' : page.path,
      ).toString();
    }
    if (page.scheme == 'https' && page.host == 'hati-a1a23.web.app') {
      return 'https://hati-a1a23.web.app/app/';
    }
    return webAppUrl;
  }

  /// The web app (D-71). Sign-in, reset and verification links come back
  /// here when started in a browser; also needs to be in the allow list.
  static const String webAppUrl = 'https://hati.web.app/app/';

  /// False until a project is linked, which lets the app boot and show a setup
  /// screen instead of crashing on a missing key.
  static bool get isConfigured => url.isNotEmpty && publishableKey.isNotEmpty;
}
