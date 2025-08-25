import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('insertOrAppendWhere', () {
    test('Insert a value when an element matches condition', () {
      final list = ['a', 'b', 'c'];
      final result = list.insertOrAppendWhere('e', (e) => e == 'c');
      expect(result, orderedEquals(['a', 'b', 'e', 'c']));

      final list2 = ['a', 'b', 'd'];
      final result2 = list2.insertOrAppendWhere('e', (e) => e == 'c');
      expect(result2, orderedEquals(['a', 'b', 'd', 'e']));
    });

    test('Insert into short lists', () {
      final list = ['a'];
      final result = list.insertOrAppendWhere('e', (e) => e == 'c');
      expect(result, orderedEquals(['a', 'e']));

      final list2 = <String>[];
      final result2 = list2.insertOrAppendWhere('e', (e) => e == 'c');
      expect(result2, orderedEquals(['e']));
    });
  });
}
