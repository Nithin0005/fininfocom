enum HighlightRule {
  odd,
  even,
  prime,
  fibonacci;

  String get displayName {
    switch (this) {
      case HighlightRule.odd:
        return 'Odd Numbers';
      case HighlightRule.even:
        return 'Even Numbers';
      case HighlightRule.prime:
        return 'Prime Numbers';
      case HighlightRule.fibonacci:
        return 'Fibonacci Sequence';
    }
  }

  String get description {
    switch (this) {
      case HighlightRule.odd:
        return 'Highlight all numbers not divisible by 2.';
      case HighlightRule.even:
        return 'Highlight all numbers divisible by 2.';
      case HighlightRule.prime:
        return 'Highlight numbers greater than 1 that only have divisors of 1 and themselves.';
      case HighlightRule.fibonacci:
        return 'Highlight numbers belonging to the Fibonacci sequence (F_n = F_n-1 + F_n-2).';
    }
  }
}
