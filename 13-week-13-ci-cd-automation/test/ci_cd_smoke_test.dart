import 'package:flutter_test/flutter_test.dart';
import 'package:week13_ci_cd_automation/app_info.dart';

void main() {
  test('AppInfo memformat SemVer + buildNumber dengan benar', () {
    const info = AppInfo(version: '1.0.0', buildNumber: 1);
    expect(info.fullVersion, '1.0.0+1');
  });
}
