/// Tiny currency-formatting helper so price display stays consistent
/// without pulling in intl for a single use case. Swap the symbol/locale
/// here later if multi-currency support is needed.
class CurrencyHelper {
  CurrencyHelper._();

  static String format(double amount) => '\$${amount.toStringAsFixed(2)}';
}
