/// Barrel file — public API for moe_flutter_foundation.
///
/// Re-exports all foundation packages in one import:
/// ```dart
/// import 'package:moe_flutter_foundation/moe_flutter_foundation.dart';
/// ```
library;

// Foundation setup
export 'src/moe_foundation.dart';

// Re-export all packages
export 'package:moe_flutter_core/moe_flutter_core.dart' hide TokenInterceptor;
export 'package:moe_flutter_auth/moe_flutter_auth.dart';
export 'package:moe_flutter_profiles/moe_flutter_profiles.dart';
export 'package:moe_flutter_settings/moe_flutter_settings.dart';
