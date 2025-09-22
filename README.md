# PricePal - Flutter Mobile App

A mobile price comparison application built with Flutter that helps users find the best deals across India's top e-commerce platforms.

## Features

- **Multi-platform Price Comparison**: Compare prices across Amazon, Flipkart, Myntra, and Meesho
- **Clean Modern UI**: Beautiful blue-themed interface optimized for mobile devices
- **Real-time Search**: Paste any product URL and get instant price comparisons
- **Best Deal Highlighting**: Automatically highlights the lowest prices and savings
- **Direct Purchase Links**: Tap any product to open it directly in the e-commerce app
- **Loading States**: Smooth loading animations while searching for prices
- **Error Handling**: User-friendly error messages and validation

## Technical Architecture

### Project Structure
```
lib/
├── constants/
│   ├── app_colors.dart       # Color scheme and brand colors
│   └── app_constants.dart    # App constants and configuration
├── models/
│   └── product.dart          # Product and comparison data models
├── screens/
│   └── home_screen.dart      # Main application screen
├── services/
│   └── price_comparison_service.dart  # Price comparison logic
├── utils/
│   └── formatters.dart       # Utility functions for formatting
├── widgets/
│   ├── loading_widget.dart   # Loading animations
│   └── product_card.dart     # Product display components
└── main.dart                 # Application entry point
```

### Key Dependencies
- `cached_network_image`: Efficient image loading and caching
- `url_launcher`: Opening external URLs in browser/apps
- `shimmer`: Loading skeleton animations
- `http`: HTTP requests for API calls

## Design System

### Colors
- **Primary**: Blue (#2563EB) - Main brand color for CTAs and highlights
- **Secondary**: Various site-specific colors (Amazon orange, Flipkart blue, etc.)
- **Success**: Green for savings and best deals
- **Error**: Red for error states
- **Background**: Light gray for overall app background
- **Surface**: White for cards and input fields

### Typography
- Clean, readable font hierarchy
- Bold weights for important information like prices
- Secondary text colors for less important details

### Components
- **Product Cards**: Display original product and comparison results
- **Loading States**: Rotating search icon with shimmer loading cards
- **Input Validation**: Real-time URL validation with helpful error messages
- **CTAs**: Prominent blue buttons for main actions

## Sample Data

The app includes realistic sample data for demonstration:
- Electronics (Samsung phones, iPhones, earbuds)
- Fashion (Nike shoes, Levi's jeans)
- Complete with actual product images and pricing variations

## Installation

1. Ensure Flutter is installed and configured
2. Clone this repository
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the application

## Usage

1. Launch the app to see the main search interface
2. Paste a product URL from any supported e-commerce site
3. Tap "Compare Prices" to search for alternatives
4. View the original product details at the top
5. Browse price comparisons below, sorted by price
6. Tap any comparison item to open the product page

## Future Enhancements

- Real API integration with price comparison services
- User accounts and wishlist functionality
- Price tracking and alerts
- Product reviews and ratings integration
- Advanced filtering and sorting options

## Development Notes

This is a client-side demonstration app using sample data. In a production environment, the `PriceComparisonService` would integrate with real web scraping APIs or price comparison services to fetch live pricing data.

The app follows Flutter best practices including:
- Proper state management
- Responsive design
- Error handling
- Performance optimization with cached images
- Clean architecture separation
