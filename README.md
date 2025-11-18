# SPACEZ - Coupon Management UI

A clean, reusable Flutter implementation of a coupon management interface with high code quality standards.

## Project Structure

```
lib/
├── constants/
│   ├── app_colors.dart          # Centralized color definitions
│   └── app_text_styles.dart     # Consistent text styling
├── models/
│   ├── coupon.dart              # Coupon data model
│   └── booking_info.dart        # Booking information model
├── widgets/
│   ├── coupon_card.dart         # Reusable coupon card component
│   └── booking_bottom_bar.dart  # Bottom booking bar component
├── pages/
│   └── coupons_page.dart        # Main coupons page
└── main.dart                    # Application entry point
```

## Features

### 1. Reusable Components
- **CouponCard**: Fully customizable coupon display widget
- **BookingBottomBar**: Booking summary with rewards banner
- Both components accept callbacks for user interactions

### 2. Type Safety
- Strongly typed data models (`Coupon`, `BookingInfo`)
- Enum-based coupon types for better type checking
- No magic strings or numbers

### 3. Code Quality Standards

#### Separation of Concerns
- Constants separated from logic
- Models separated from UI
- Widgets are composable and single-purpose

#### Naming Conventions
- Classes: PascalCase (`CouponCard`)
- Variables: camelCase (`bookingInfo`)
- Private methods: underscore prefix (`_buildPriceTag`)
- Constants: camelCase in static classes (`AppColors.primary`)

#### Documentation
- Every class has a doc comment
- Complex methods have inline comments
- Clear parameter names

#### Best Practices
- Immutable models using `const` constructors
- Factory constructors for sample data
- Proper widget lifecycle management
- SafeArea for bottom bar
- IntrinsicHeight for dynamic card heights

## Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)

### Installation

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the app

## Usage

### Basic Implementation

```dart
import 'package:flutter/material.dart';
import 'pages/coupons_page.dart';

void main() {
  runApp(MaterialApp(
    home: CouponsPage(),
  ));
}
```

### Using Individual Components

```dart
// Using CouponCard
CouponCard(
  coupon: Coupon(
    id: '1',
    title: 'LONGSTAY',
    description: '15% off for 5+ days',
    priceTag: 6900,
    type: CouponType.standard,
  ),
  onApply: () => print('Coupon applied!'),
  onReadMore: () => print('Read more clicked'),
)

// Using BookingBottomBar
BookingBottomBar(
  bookingInfo: BookingInfo(
    originalPrice: 19500,
    discountedPrice: 16000,
    checkInDate: DateTime(2024, 4, 24),
    checkOutDate: DateTime(2024, 4, 26),
    numberOfGuests: 8,
  ),
  onReserve: () => print('Reserve clicked!'),
  showRewardsMessage: true,
)
```

### Customizing Colors

Edit `lib/constants/app_colors.dart`:

```dart
class AppColors {
  static const Color primary = Color(0xFFB85C38); // Your brand color
  static const Color success = Color(0xFF2D6A4F);  // Your success color
  // ... etc
}
```

## Key Design Decisions

### 1. Indian Number Formatting
Prices use Indian numbering system (1,00,000 instead of 100,000)

### 2. Responsive Design
- Uses flexible layouts (`Expanded`, `IntrinsicHeight`)
- Adapts to different screen sizes
- SafeArea for notched devices

### 3. Accessibility
- Proper semantic widgets
- Touch targets meet minimum size requirements (48x48)
- High contrast text

### 4. Performance
- Const constructors where possible
- Minimal rebuilds
- Efficient list rendering with ListView

## Code Quality Checklist

- ✅ No hardcoded strings (all in constants)
- ✅ No magic numbers (all dimensions defined)
- ✅ Type-safe models
- ✅ Proper separation of concerns
- ✅ Reusable components
- ✅ Documented code
- ✅ Consistent naming conventions
- ✅ Error handling for callbacks
- ✅ Proper widget lifecycle
- ✅ Responsive design

## Testing Recommendations

```dart
// Unit test for price formatting
test('formats Indian prices correctly', () {
  expect(formatPrice(16000), '16,000');
  expect(formatPrice(100000), '1,00,000');
});

// Widget test for CouponCard
testWidgets('CouponCard displays all information', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: CouponCard(
        coupon: Coupon.sample(),
      ),
    ),
  );

  expect(find.text('LONGSTAY'), findsOneWidget);
  expect(find.text('Apply'), findsOneWidget);
});
```

## Future Enhancements

1. **State Management**: Add Provider/Riverpod for coupon application state
2. **API Integration**: Replace sample data with real API calls
3. **Animations**: Add smooth transitions for coupon application
4. **Localization**: Support multiple languages
5. **Dark Mode**: Add theme switching support
6. **Accessibility**: Add semantic labels and screen reader support

## Architecture Highlights

### Component Hierarchy
```
CouponsPage
├── AppBar
├── ListView
│   ├── CouponCard (standard coupons)
│   ├── Section Header
│   └── CouponCard (payment offers)
└── BookingBottomBar
    ├── Rewards Banner
    └── Booking Info + Reserve Button
```

### Data Flow
1. Models define the data structure
2. Page manages state and data
3. Widgets receive data through props
4. Callbacks bubble events back to page

## License

This is a demonstration project. Adjust licensing as needed for your use case.
