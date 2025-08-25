import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('appendAll', () {
    test('Append all values', () {
      final list = [0, 1, 2, 3];
      final result = list.appendAll([4, 5, 6]);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6]));
    });
  });
}
