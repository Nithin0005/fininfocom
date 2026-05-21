import '../entities/highlight_rule.dart';
import '../entities/number_item.dart';
import '../repositories/number_repository.dart';

class GetHighlightedNumbers {
  final NumberRepository repository;

  GetHighlightedNumbers(this.repository);

  List<NumberItem> execute({
    required HighlightRule rule,
    int start = 1,
    int end = 100,
  }) {
    final numbers = repository.getNumbers(start: start, end: end);
    final maxNum = numbers.isNotEmpty ? numbers.reduce((curr, next) => curr > next ? curr : next) : end;
    
    // Precompute Fibonacci numbers up to the maximum number for O(1) lookups
    final fibSet = _generateFibonacciUpTo(maxNum);

    return numbers.map((number) {
      final isHighlighted = _matchesRule(number, rule, fibSet);
      final explanation = _getExplanation(number, rule, isHighlighted);
      return NumberItem(
        value: number,
        isHighlighted: isHighlighted,
        activeRule: rule,
        explanation: explanation,
      );
    }).toList();
  }

  bool _matchesRule(int number, HighlightRule rule, Set<int> fibSet) {
    switch (rule) {
      case HighlightRule.odd:
        return number % 2 != 0;
      case HighlightRule.even:
        return number % 2 == 0;
      case HighlightRule.prime:
        return _isPrime(number);
      case HighlightRule.fibonacci:
        return fibSet.contains(number);
    }
  }

  String _getExplanation(int number, HighlightRule rule, bool isHighlighted) {
    if (!isHighlighted) {
      switch (rule) {
        case HighlightRule.odd:
          return '$number is an even number.';
        case HighlightRule.even:
          return '$number is an odd number.';
        case HighlightRule.prime:
          if (number <= 1) return '$number is not prime because prime numbers must be greater than 1.';
          return '$number is composite because it has other divisors.';
        case HighlightRule.fibonacci:
          return '$number is not in the Fibonacci sequence.';
      }
    }

    switch (rule) {
      case HighlightRule.odd:
        return '$number is an odd number because it is not divisible by 2.';
      case HighlightRule.even:
        return '$number is an even number because it is divisible by 2.';
      case HighlightRule.prime:
        return '$number is a prime number. It only has two distinct positive divisors: 1 and itself.';
      case HighlightRule.fibonacci:
        return '$number is a Fibonacci number, formed by adding the two preceding numbers.';
    }
  }

  /// Check if a number is prime using O(sqrt(N)) trial division
  bool _isPrime(int n) {
    if (n <= 1) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;
    for (int i = 3; i * i <= n; i += 2) {
      if (n % i == 0) return false;
    }
    return true;
  }

  /// Generate Fibonacci numbers up to the limit for O(1) set check
  Set<int> _generateFibonacciUpTo(int limit) {
    final fibs = <int>{};
    if (limit < 1) return fibs;
    
    int a = 0;
    int b = 1;
    while (b <= limit) {
      fibs.add(b);
      int next = a + b;
      a = b;
      b = next;
    }
    return fibs;
  }
}
