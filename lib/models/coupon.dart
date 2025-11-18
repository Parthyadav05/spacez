/// Model class representing a coupon offer
class Coupon {
  final String id;
  final String title;
  final String description;
  final double priceTag;
  final CouponType type;

  const Coupon({
    required this.id,
    required this.title,
    required this.description,
    required this.priceTag,
    required this.type,
  });

  /// Factory constructor for creating sample data
  factory Coupon.sample({
    String id = '1',
    String title = 'LONGSTAY',
    String description = '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
    double priceTag = 6900,
    CouponType type = CouponType.standard,
  }) {
    return Coupon(
      id: id,
      title: title,
      description: description,
      priceTag: priceTag,
      type: type,
    );
  }
}

/// Enum to differentiate between coupon types
enum CouponType {
  standard,
  payment,
}
