extension ListExtensions<T> on List<T> {
  /// Returns only unique elements (keeps first occurrence).
  List<T> unique() => toSet().toList();

  /// Splits list into chunks of given size.
  List<List<T>> chunked(int size) {
    List<List<T>> chunks = [];
    for (var i = 0; i < length; i += size) {
      chunks.add(skip(i).take(size).toList());
    }
    return chunks;
  }

  /// Get the first element or null if empty.
  T? get firstOrNull => isEmpty ? null : first;

  /// Get the last element or null if empty.
  T? get lastOrNull => isEmpty ? null : last;

  /// Shuffle list and return new list.
  List<T> shuffledList() {
    List<T> copy = List.from(this);
    copy.shuffle();
    return copy;
  }

  /// Reverse list and return new list.
  List<T> get reversedList => List.from(reversed);

  /// Safely get element by index or return null if out of range.
  T? elementAtOrNull(int index) =>
      (index < 0 || index >= length) ? null : this[index];

  /// Join list with separator (like string join but works with toString).
  String joinWith([String separator = ", "]) =>
      map((e) => e.toString()).join(separator);

  /// Removes all null values from a list (if nullable type).
  List<T> removeNulls() => where((e) => e != null).toList();

  /// Map with index.
  List<R> mapIndexed<R>(R Function(int index, T item) transform) {
    var result = <R>[];
    for (var i = 0; i < length; i++) {
      result.add(transform(i, this[i]));
    }
    return result;
  }

  /// Returns true if list is null or empty.
  bool get isNullOrEmpty => isEmpty;

  /// Count elements with condition.
  int countWhere(bool Function(T element) test) =>
      where(test).length;
}
extension NumericListExtensions on List<num> {
  /// Sum of all elements.
  num get sum => fold(0, (prev, e) => prev + e);

  /// Average of all elements.
  double get average => isEmpty ? 0 : sum / length;

  /// Maximum value or null if empty.
  num? get max => isEmpty ? null : reduce((a, b) => a > b ? a : b);

  /// Minimum value or null if empty.
  num? get min => isEmpty ? null : reduce((a, b) => a < b ? a : b);

  /// Median value.
  double? get median {
    if (isEmpty) return null;
    var sorted = [...this]..sort();
    int mid = sorted.length ~/ 2;
    if (sorted.length.isOdd) {
      return sorted[mid].toDouble();
    } else {
      return ((sorted[mid - 1] + sorted[mid]) / 2).toDouble();
    }
  }

  /// Standard deviation.
  double get standardDeviation {
    if (isEmpty) return 0;
    double mean = average;
    double variance =
        map((e) => (e - mean) * (e - mean)).reduce((a, b) => a + b) /
            length;
    return variance.sqrt();
  }

  /// Normalize values (scale between 0 and 1).
  List<double> normalize() {
    if (isEmpty) return [];
    num minValue = min!;
    num maxValue = max!;
    num range = maxValue - minValue;
    if (range == 0) return List.filled(length, 0);
    return map((e) => ((e - minValue) / range).toDouble()).toList();
  }
}

/// Helper extension for sqrt
extension NumSqrtExtension on num {
  double sqrt() => (this is double ? this : toDouble()).toDouble().sqrt();
}
