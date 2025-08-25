import 'package:darq/darq.dart';
import 'package:test/test.dart';

void main() {
  group('append', () {
    test('Append one value', () {
      final list = [0, 1, 2, 3];
      final result = list.append(4);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4]));
    });

    test('Append two values', () {
      final list = [0, 1, 2, 3];
      final result = list.append2(4, 5);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5]));
    });

    test('Append three values', () {
      final list = [0, 1, 2, 3];
      final result = list.append3(4, 5, 6);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6]));
    });

    test('Append four values', () {
      final list = [0, 1, 2, 3];
      final result = list.append4(4, 5, 6, 7);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7]));
    });

    test('Append five values', () {
      final list = [0, 1, 2, 3];
      final result = list.append5(4, 5, 6, 7, 8);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7, 8]));
    });

    test('Append six values', () {
      final list = [0, 1, 2, 3];
      final result = list.append6(4, 5, 6, 7, 8, 9);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7, 8, 9]));
    });

    test('Append seven values', () {
      final list = [0, 1, 2, 3];
      final result = list.append7(4, 5, 6, 7, 8, 9, 10);
      expect(result, orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10]));
    });

    test('Append eight values', () {
      final list = [0, 1, 2, 3];
      final result = list.append8(4, 5, 6, 7, 8, 9, 10, 11);
      expect(
        result,
        orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]),
      );
    });

    test('Append nine values', () {
      final list = [0, 1, 2, 3];
      final result = list.append9(4, 5, 6, 7, 8, 9, 10, 11, 12);
      expect(
        result,
        orderedEquals(<int>[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]),
      );
    });
  });
}
