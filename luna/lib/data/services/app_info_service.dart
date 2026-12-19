import 'package:package_info_plus/package_info_plus.dart';

/// 설치된 앱의 버전 정보를 읽는다.
/// pubspec.yaml의 `version: 1.0.0+1`이 빌드할 때 앱에 들어가므로,
/// 화면에 버전을 직접 적지 않고 실행 중에 읽어 온다.
class AppInfoService {
  /// `1.0.0 (1)`처럼 버전 이름과 빌드 번호를 합친 문구
  Future<String> getVersionLabel() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version} (${info.buildNumber})';
  }
}
