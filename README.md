# MOE-Flutter-Foundation

Foundation meta-package for MOE Flutter ecosystem â€” bundles Core + Settings + Profiles + Auth in one import.

## Installation

```yaml
dependencies:
  moe_flutter_foundation:
    git:
      url: https://github.com/mindofemanizer/MOE-Flutter-Foundation.git
      ref: v1.0.0
```

## Usage

### One-Call Setup

```dart
import 'package:moe_flutter_foundation/moe_flutter_foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  await MoeFoundation.setup(
    envConfig: EnvConfig.fromEnvironment(),
    environment: Environment.production,
    authConfig: MoeAuthConfig(
      googleClientId: 'xxx.apps.googleusercontent.com',
      enableOtp: true,
    ),
    profilesConfig: MoeProfilesConfig(),
    settingsConfig: MoeSettingsConfig(),
    sharedPreferences: prefs,
  );

  runApp(MoeFoundationProviderScope(child: const MyApp()));
}
```

### Single Import

```dart
// one import gets everything
import 'package:moe_flutter_foundation/moe_flutter_foundation.dart';

// access all packages
MoeCore.setup(...);
MoeAuth.setup(...);
MoeProfiles.setup(...);
MoeSettings.setup(...);

// all providers available
ref.watch(authSessionProvider);
ref.watch(profileProvider);
ref.watch(settingsProvider);
ref.watch(dioProvider);
```

## What's Bundled

| Package | Description |
|--------|-------------|
| `moe_flutter_core` | API client, theme, constants, utils, error handling |
| `moe_flutter_auth` | Login, register, session, token management |
| `moe_flutter_profiles` | User profile CRUD, avatar upload |
| `moe_flutter_settings` | Global key-value settings, cached, typed |
