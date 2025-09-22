import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/product.dart';
import '../constants/app_colors.dart';
import '../utils/formatters.dart';

class OriginalProductCard extends StatelessWidget {
  final Product product;

  const OriginalProductCard({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.border,
                    child: const Icon(Icons.image, color: AppColors.textTertiary),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.border,
                    child: const Icon(Icons.error, color: AppColors.error),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          _getSiteIcon(product.originalSite),
                          size: 16,
                          color: _getSiteColor(product.originalSite),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          product.originalSite,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      Formatters.formatCurrency(product.originalPrice),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Price Comparison',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getSiteIcon(String site) {
    switch (site.toLowerCase()) {
      case 'amazon':
        return Icons.shopping_cart;
      case 'flipkart':
        return Icons.shopping_bag;
      case 'myntra':
        return Icons.checkroom;
      case 'meesho':
        return Icons.store;
      default:
        return Icons.shopping_basket;
    }
  }

  Color _getSiteColor(String site) {
    switch (site.toLowerCase()) {
      case 'amazon':
        return AppColors.amazon;
      case 'flipkart':
        return AppColors.flipkart;
      case 'myntra':
        return AppColors.myntra;
      case 'meesho':
        return AppColors.meesho;
      default:
        return AppColors.primary;
    }
  }
}

class ComparisonProductCard extends StatelessWidget {
  final ProductComparison comparison;
  final double originalPrice;

  const ComparisonProductCard({
    Key? key,
    required this.comparison,
    required this.originalPrice,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isLowestPrice = comparison.savings > 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Material(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _launchUrl(comparison.url),
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CachedNetworkImage(
                    imageUrl: comparison.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 60,
                      height: 60,
                      color: AppColors.border,
                      child: const Icon(Icons.image, color: AppColors.textTertiary, size: 20),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 60,
                      height: 60,
                      color: AppColors.border,
                      child: const Icon(Icons.error, color: AppColors.error, size: 20),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _getSiteIcon(comparison.site),
                            size: 16,
                            color: _getSiteColor(comparison.site),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            comparison.site,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            Formatters.formatCurrency(comparison.price),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (isLowestPrice) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.success,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Best Price',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (comparison.savings > 0) ...[
                        const SizedBox(height: 2),
                        Text(
                          Formatters.formatSavings(comparison.savings),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.success,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Icon(
                  Icons.open_in_new,
                  size: 16,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getSiteIcon(String site) {
    switch (site.toLowerCase()) {
      case 'amazon':
        return Icons.shopping_cart;
      case 'flipkart':
        return Icons.shopping_bag;
      case 'myntra':
        return Icons.checkroom;
      case 'meesho':
        return Icons.store;
      default:
        return Icons.shopping_basket;
    }
  }

  Color _getSiteColor(String site) {
    switch (site.toLowerCase()) {
      case 'amazon':
        return AppColors.amazon;
      case 'flipkart':
        return AppColors.flipkart;
      case 'myntra':
        return AppColors.myntra;
      case 'meesho':
        return AppColors.meesho;
      default:
        return AppColors.primary;
    }
  }

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}