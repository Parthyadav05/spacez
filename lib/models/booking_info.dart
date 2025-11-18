/// Model class representing booking information
class BookingInfo {
  final double originalPrice;
  final double discountedPrice;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final int numberOfGuests;

  const BookingInfo({
    required this.originalPrice,
    required this.discountedPrice,
    required this.checkInDate,
    required this.checkOutDate,
    required this.numberOfGuests,
  });

  /// Calculate the number of nights
  int get numberOfNights {
    return checkOutDate.difference(checkInDate).inDays;
  }

  /// Format date range
  String get dateRangeFormatted {
    final checkInFormatted = '${checkInDate.day} ${_getMonthAbbreviation(checkInDate.month)}';
    final checkOutFormatted = '${checkOutDate.day} ${_getMonthAbbreviation(checkOutDate.month)}';
    return '$checkInFormatted - $checkOutFormatted';
  }

  String _getMonthAbbreviation(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  /// Factory constructor for sample data
  factory BookingInfo.sample() {
    return BookingInfo(
      originalPrice: 19500,
      discountedPrice: 16000,
      checkInDate: DateTime(2024, 4, 24),
      checkOutDate: DateTime(2024, 4, 26),
      numberOfGuests: 8,
    );
  }
}
