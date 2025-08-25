import 'package:darq/src/utility/equality_comparer.dart';

extension SplitExtension<T> on Iterable<T> {
  /// Splits the is iterable into multiple iterables on elements that match
  /// the separator.
  ///
  /// Optionally a [comparer] can be provided to determine if an element
  /// is equal to the separator.
  ///
  /// If [keepSeparator] is true, the returned iterables will be interleaved with
  /// the value of the separator. Otherwise, the separator elements will be omitted
  /// from the output.
  ///
  /// Example:
  ///
  ///     void main() {
  ///       final list = ['a', ' ', 'b', 'c', ' ', 'd'];
  ///       final result = list.split(' ');
  ///
  ///       // Result: [
  ///       //   ['a''],
  ///       //   ['b', 'c'],
  ///       //   ['d'],
  ///       // ]
  ///     }
  Iterable<Iterable<T>> split(
    T separator, {
    bool Function(T separator, T element)? comparer,
    bool keepSeparator = false,
  }) sync* {
    var buffer = <T>[];

    comparer ??= EqualityComparer.forType<T>().compare;

    for (final o in this) {
      if (comparer(separator, o)) {
        yield List.unmodifiable(buffer);
        if (keepSeparator) yield [separator];
        buffer = <T>[];
      } else {
        buffer.add(o);
      }
    }

    if (buffer.isNotEmpty) {
      yield List.unmodifiable(buffer);
    }
  }
}
