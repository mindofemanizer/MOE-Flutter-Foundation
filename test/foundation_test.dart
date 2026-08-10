import 'package:flutter_test/flutter_test.dart';
import 'package:moe_flutter_foundation/moe_flutter_foundation.dart';

void main() {
  test('MoeFoundation exists and can be referenced', () {
    // MoeFoundation.setup() requires SharedPreferences + EnvConfig
    // Just verify the class is accessible
    expect(MoeFoundation, isNotNull);
  });

  test('MoeFoundationProviderScope exists', () {
    expect(MoeFoundationProviderScope, isNotNull);
  });

  test('all foundation packages are exported', () {
    // Verify re-exports are accessible
    expect(MoeCore, isNotNull);
    expect(MoeAuth, isNotNull);
    expect(MoeProfiles, isNotNull);
    expect(MoeSettings, isNotNull);
  });
}
