class Formatters {
  static String formatCurrency(double amount) {
    // Simple Indian currency formatting
    return '₹${amount.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';
  }

  static String formatSavings(double savings) {
    if (savings <= 0) return '';
    return 'Save ${formatCurrency(savings)}';
  }

  static String formatSavingsPercentage(double percentage) {
    if (percentage <= 0) return '';
    return '${percentage.toStringAsFixed(0)}% off';
  }

  static String getSiteDisplayName(String site) {
    switch (site.toLowerCase()) {
      case 'amazon':
        return 'Amazon';
      case 'flipkart':
        return 'Flipkart';
      case 'myntra':
        return 'Myntra';
      case 'meesho':
        return 'Meesho';
      default:
        return site;
    }
  }

  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  static String? extractSiteFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final host = uri.host.toLowerCase();

      if (host.contains('amazon')) return 'amazon';
      if (host.contains('flipkart')) return 'flipkart';
      if (host.contains('myntra')) return 'myntra';
      if (host.contains('meesho')) return 'meesho';

      return null;
    } catch (e) {
      return null;
    }
  }
}