import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('max', () {
    test('on ints', () {
      final list = [0, 1, 2, 3];
      final result = list.max();
      expect(result, 3);
    });

    test('on Strings', () {
      final list = ['0', '1', '2', '3', '10'];
      final result = list.max();
      expect(result, '3');
    });

    test('on Strings with comparer', () {
      final list = ['0', '1', '2', '3', '10'];
      final result = list.max((a, b) => int.parse(a).compareTo(int.parse(b)));
      expect(result, '10');
    });

    test('Error: on empty list', () {
      final list = <int>[];
      void task() => list.max();
      expect(task, throwsA(isA<StateError>()));
    });

    test('Error: on unsupported type with no comparer', () {
      final list = [Symbol.empty, Symbol.empty];
      void task() => list.max();
      expect(task, throwsA(isA<ArgumentError>()));
    });
  });
}
