import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/data/services/app_info_service.dart';
import 'package:movielog/view_models/about_view_model.dart';

class _FakeAppInfoService implements AppInfoService {
  _FakeAppInfoService(this._result);

  final Future<String> Function() _result;

  @override
  Future<String> getVersionLabel() => _result();
}

void main() {
  test('처음에는 확인 중 문구를 보여주고, 읽은 버전으로 바꾼 뒤 알린다', () async {
    final vm = AboutViewModel(_FakeAppInfoService(() async => '1.0.0 (1)'));
    var notified = 0;
    vm.addListener(() => notified++);

    expect(vm.versionLabel, '확인 중...');
    await vm.load();

    expect(vm.versionLabel, '1.0.0 (1)');
    expect(notified, 1);
  });

  test('버전을 읽지 못하면 화면 오류 대신 확인할 수 없음 문구로 바꾼다', () async {
    final vm = AboutViewModel(
      _FakeAppInfoService(() async => throw Exception('plugin missing')),
    );

    await vm.load();

    expect(vm.versionLabel, '확인할 수 없음');
  });

  test('읽는 동안 dispose되면 notifyListeners를 호출하지 않는다', () async {
    final completer = Completer<String>();
    final vm = AboutViewModel(_FakeAppInfoService(() => completer.future));

    final loading = vm.load();
    vm.dispose();
    completer.complete('1.0.0 (1)');

    // dispose된 ChangeNotifier에 notifyListeners를 부르면 예외가 난다
    await expectLater(loading, completes);
  });
}
