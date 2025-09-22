class AppConstants {
  static const String appName = 'PricePal';
  static const String appTagline = 'Find the best prices across India\'s top e-commerce sites';

  static const List<String> supportedSites = [
    'amazon.in',
    'amazon.com', 
    'flipkart.com',
    'myntra.com',
    'meesho.com'
  ];

  static const Map<String, String> siteNames = {
    'amazon': 'Amazon',
    'flipkart': 'Flipkart',
    'myntra': 'Myntra',
    'meesho': 'Meesho',
  };

  static const List<String> sampleUrls = [
    'https://www.amazon.in/Samsung-Galaxy-Storage-Titanium-Warranty/dp/B0CMDRCX4F',
    'https://www.flipkart.com/apple-iphone-15-pro-blue-titanium-128-gb/p/itm6ac6485515ab4',
    'https://www.myntra.com/casual-shoes/nike/nike-men-white-air-max-270-sneakers/10339871/buy',
    'https://www.meesho.com/boat-airdopes-141-bluetooth-truly-wireless-in-ear-earbuds/p/3rm1yw'
  ];

  // Animation durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration loadingDuration = Duration(seconds: 2);
}