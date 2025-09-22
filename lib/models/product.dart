class Product {
  final String id;
  final String name;
  final String image;
  final String originalSite;
  final double originalPrice;
  final String originalUrl;
  final List<ProductComparison> comparisons;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.originalSite,
    required this.originalPrice,
    required this.originalUrl,
    required this.comparisons,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      originalSite: json['originalSite'],
      originalPrice: json['originalPrice'].toDouble(),
      originalUrl: json['originalUrl'],
      comparisons: (json['comparisons'] as List)
          .map((comparison) => ProductComparison.fromJson(comparison))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'originalSite': originalSite,
      'originalPrice': originalPrice,
      'originalUrl': originalUrl,
      'comparisons': comparisons.map((c) => c.toJson()).toList(),
    };
  }
}

class ProductComparison {
  final String site;
  final double price;
  final double savings;
  final String url;
  final String image;

  ProductComparison({
    required this.site,
    required this.price,
    required this.savings,
    required this.url,
    required this.image,
  });

  factory ProductComparison.fromJson(Map<String, dynamic> json) {
    return ProductComparison(
      site: json['site'],
      price: json['price'].toDouble(),
      savings: json['savings'].toDouble(),
      url: json['url'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'site': site,
      'price': price,
      'savings': savings,
      'url': url,
      'image': image,
    };
  }

  double get savingsPercentage => (savings / (price + savings)) * 100;
}