import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('insertWhere', () {
    test('Insert a value when an element matches condition', () {
      final list = ['a', 'b', 'c'];
      final result = list.insertWhere('e', (e) => e == 'c');
      expect(result, orderedEquals(['a', 'b', 'e', 'c']));

      final list2 = ['a', 'b', 'd'];
      final result2 = list2.insertWhere('e', (e) => e == 'c');
      expect(result2, orderedEquals(['a', 'b', 'd']));
    });

    test('Insert into short lists', () {
      final list = ['a'];
      final result = list.insertWhere('e', (e) => e == 'c');
      expect(result, orderedEquals(['a']));

      final list2 = <String>[];
      final result2 = list2.insertWhere('e', (e) => e == 'c');
      expect(result2, orderedEquals([]));
    });
  });
}
