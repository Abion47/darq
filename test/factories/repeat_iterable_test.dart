import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('RepeatIterable', () {
    test('Creating a repeat iterable', () {
      final e = RepeatIterable('abc', 3);
      expect(e, isA<Iterable<String>>());
      expect(e, orderedEquals(<String>['abc', 'abc', 'abc']));
    });

    test('Creating a repeat iterable with zero count', () {
      final e = RepeatIterable('abc', 0);
      expect(e, isA<Iterable<Object>>());
      expect(e, orderedEquals(<String>[]));
    });

    test('Error: negative count', () {
      void task() => RepeatIterable('abc', -1);
      expect(task, throwsA(isA<AssertionError>()));
    });
  });
}
