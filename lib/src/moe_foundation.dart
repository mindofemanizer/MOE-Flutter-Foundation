import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moe_flutter_core/moe_flutter_core.dart';
import 'package:moe_flutter_auth/moe_flutter_auth.dart';
import 'package:moe_flutter_profiles/moe_flutter_profiles.dart';
import 'package:moe_flutter_settings/moe_flutter_settings.dart';

/// One-call setup for all foundation packages.
///
/// Bundles: Core + Auth + Profiles + Settings.
///
/// ```dart
/// void main() async {
///   WidgetsFlutterBinding.ensureInitialize();
///   final prefs = await SharedPreferences.getInstance();
///
///   await MoeFoundation.setup(
///     envConfig: EnvConfig.fromEnvironment(),
///     environment: Environment.production,
///     authConfig: MoeAuthConfig(
///       googleClientId: 'xxx.apps.googleusercontent.com',
///     ),
///     profilesConfig: MoeProfilesConfig(),
///     settingsConfig: MoeSettingsConfig(),
///     sharedPreferences: prefs,
///   );
///
///   runApp(const ProviderScope(child: MyApp()));
/// }
/// ```
class MoeFoundation {
  static late SharedPreferences _sharedPreferences;

  static Future<void> setup({
    required EnvConfig envConfig,
    Environment environment = Environment.development,
    MoeAuthConfig authConfig = const MoeAuthConfig(),
    MoeProfilesConfig profilesConfig = const MoeProfilesConfig(),
    MoeSettingsConfig settingsConfig = const MoeSettingsConfig(),
    required SharedPreferences sharedPreferences,
  }) async {
    _sharedPreferences = sharedPreferences;

    // 1. Core (wajib pertama)
    MoeCore.setup(envConfig: envConfig, environment: environment);

    // 2. Auth
    MoeAuth.setup(config: authConfig);

    // 3. Profiles
    MoeProfiles.setup(config: profilesConfig);

    // 4. Settings
    MoeSettings.setup(config: settingsConfig);
  }

  static SharedPreferences get sharedPreferences => _sharedPreferences;
}

/// ProviderScope override helper — pre-configured with foundation overrides.
///
/// Usage:
/// ```dart
/// runApp(MoeFoundationProviderScope(child: MyApp()));
/// ```
class MoeFoundationProviderScope extends StatelessWidget {
  final Widget child;
  final List<Override>? overrides;

  const MoeFoundationProviderScope({
    super.key,
    required this.child,
    this.overrides,
  });

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      overrides: [
        sharedPreferencesProvider
            .overrideWithValue(MoeFoundation.sharedPreferences),
        ...?overrides,
      ],
      child: child,
    );
  }
}
