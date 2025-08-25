import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('awaitAny', () {
    test('await futures', () async {
      final list = [Future.value(1)];
      final result = await list.awaitAny();
      expect(result, 1);
    });

    test('await delayed futures', () async {
      final list = [
        Future<void>.delayed(const Duration(seconds: 3)).then((_) => 1),
        Future<void>.delayed(const Duration(seconds: 2)).then((_) => 2),
        Future<void>.delayed(const Duration(seconds: 1)).then((_) => 3),
      ];
      final result = await list.awaitAny();
      expect(result, 3);
    });
  });
}
