import 'dart:math';
import '../models/product.dart';

class PriceComparisonService {
  static final PriceComparisonService _instance = PriceComparisonService._internal();
  factory PriceComparisonService() => _instance;
  PriceComparisonService._internal();

  // Sample data for demonstration
  final List<Product> _sampleProducts = [
    Product(
      id: '1',
      name: 'Samsung Galaxy S24 Ultra 256GB',
      image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=400&h=400&fit=crop',
      originalSite: 'Amazon',
      originalPrice: 124999,
      originalUrl: 'https://amazon.in/samsung-galaxy-s24-ultra',
      comparisons: [
        ProductComparison(
          site: 'Flipkart',
          price: 119999,
          savings: 5000,
          url: 'https://flipkart.com/samsung-galaxy-s24-ultra',
          image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Myntra',
          price: 122999,
          savings: 2000,
          url: 'https://myntra.com/samsung-galaxy-s24-ultra',
          image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=300&h=300&fit=crop',
        ),
      ],
    ),
    Product(
      id: '2',
      name: 'Apple iPhone 15 Pro 128GB',
      image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=400&h=400&fit=crop',
      originalSite: 'Flipkart',
      originalPrice: 134900,
      originalUrl: 'https://flipkart.com/apple-iphone-15-pro',
      comparisons: [
        ProductComparison(
          site: 'Amazon',
          price: 129900,
          savings: 5000,
          url: 'https://amazon.in/apple-iphone-15-pro',
          image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Meesho',
          price: 132900,
          savings: 2000,
          url: 'https://meesho.com/apple-iphone-15-pro',
          image: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=300&h=300&fit=crop',
        ),
      ],
    ),
    Product(
      id: '3',
      name: 'Nike Air Max 270 Running Shoes',
      image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=400&fit=crop',
      originalSite: 'Myntra',
      originalPrice: 12995,
      originalUrl: 'https://myntra.com/nike-air-max-270',
      comparisons: [
        ProductComparison(
          site: 'Amazon',
          price: 11495,
          savings: 1500,
          url: 'https://amazon.in/nike-air-max-270',
          image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Flipkart',
          price: 11995,
          savings: 1000,
          url: 'https://flipkart.com/nike-air-max-270',
          image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Meesho',
          price: 10995,
          savings: 2000,
          url: 'https://meesho.com/nike-air-max-270',
          image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=300&h=300&fit=crop',
        ),
      ],
    ),
    Product(
      id: '4',
      name: 'Boat Airdopes 141 Bluetooth Earbuds',
      image: 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=400&h=400&fit=crop',
      originalSite: 'Amazon',
      originalPrice: 2999,
      originalUrl: 'https://amazon.in/boat-airdopes-141',
      comparisons: [
        ProductComparison(
          site: 'Flipkart',
          price: 2799,
          savings: 200,
          url: 'https://flipkart.com/boat-airdopes-141',
          image: 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Meesho',
          price: 2499,
          savings: 500,
          url: 'https://meesho.com/boat-airdopes-141',
          image: 'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=300&h=300&fit=crop',
        ),
      ],
    ),
    Product(
      id: '5',
      name: 'Levi\'s 511 Slim Fit Jeans',
      image: 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400&h=400&fit=crop',
      originalSite: 'Myntra',
      originalPrice: 3999,
      originalUrl: 'https://myntra.com/levis-511-slim-jeans',
      comparisons: [
        ProductComparison(
          site: 'Amazon',
          price: 3599,
          savings: 400,
          url: 'https://amazon.in/levis-511-slim-jeans',
          image: 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=300&h=300&fit=crop',
        ),
        ProductComparison(
          site: 'Flipkart',
          price: 3799,
          savings: 200,
          url: 'https://flipkart.com/levis-511-slim-jeans',
          image: 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=300&h=300&fit=crop',
        ),
      ],
    ),
  ];

  Future<Product?> searchProduct(String url) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Randomly select a product from sample data for demonstration
    final random = Random();
    final selectedProduct = _sampleProducts[random.nextInt(_sampleProducts.length)];

    return selectedProduct;
  }

  List<String> getSupportedSites() {
    return [
      'amazon.in',
      'amazon.com',
      'flipkart.com',
      'myntra.com',
      'meesho.com'
    ];
  }

  bool isUrlSupported(String url) {
    try {
      final uri = Uri.parse(url);
      final host = uri.host.toLowerCase();

      return getSupportedSites().any((site) => host.contains(site.split('.')[0]));
    } catch (e) {
      return false;
    }
  }
}