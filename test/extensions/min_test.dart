import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('min', () {
    test('on ints', () {
      final list = [0, 1, 2, 3];
      final result = list.min();
      expect(result, 0);
    });

    test('on Strings', () {
      final list = ['0', '1', '2', '3', '10'];
      final result = list.min();
      expect(result, '0');
    });

    test('on Strings with comparer', () {
      final list = ['0', '1', '2', '3', '10'];
      final result = list.min((a, b) => int.parse(a).compareTo(int.parse(b)));
      expect(result, '0');
    });

    test('Error: on empty list', () {
      final list = <int>[];
      void task() => list.min();
      expect(task, throwsA(isA<StateError>()));
    });

    test('Error: on unsupported type with no comparer', () {
      final list = [Symbol.empty, Symbol.empty];
      void task() => list.min();
      expect(task, throwsA(isA<ArgumentError>()));
    });
  });
}
