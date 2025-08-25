import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('interleave', () {
    test('Interleave equal lists', () {
      final list = [0, 1, 2];
      final other = [3, 4, 5];
      final result = list.interleave(other);
      expect(result, orderedEquals(<int>[0, 3, 1, 4, 2, 5]));
    });

    test('Interleave unequal lists', () {
      final list = [0, 1];
      final others = [5];
      final result = list.interleave(others);
      expect(result, orderedEquals(<int>[0, 5, 1]));
    });
  });
}
