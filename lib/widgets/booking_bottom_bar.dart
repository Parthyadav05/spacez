import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/booking_info.dart';

/// A reusable widget that displays booking information and reserve button
class BookingBottomBar extends StatelessWidget {
  final BookingInfo bookingInfo;
  final VoidCallback? onReserve;
  final bool showRewardsMessage;

  const BookingBottomBar({
    Key? key,
    required this.bookingInfo,
    this.onReserve,
    this.showRewardsMessage = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showRewardsMessage) _buildRewardsBanner(),
        _buildBookingBar(),
      ],
    );
  }

  /// Builds the green rewards banner
  Widget _buildRewardsBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      color: AppColors.success,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.card_giftcard,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            'Book now & Unlock exclusive rewards!',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the main booking bar with price and reserve button
  Widget _buildBookingBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: _buildPriceSection(),
            ),
            const SizedBox(width: 16),
            _buildReserveButton(),
          ],
        ),
      ),
    );
  }

  /// Builds the price section with original and discounted prices
  Widget _buildPriceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Original price, Discounted price and nights - all in same line
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                '₹${_formatPrice(bookingInfo.originalPrice)}',
                style: AppTextStyles.priceOriginal,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '₹${_formatPrice(bookingInfo.discountedPrice)}',
              style: AppTextStyles.priceDiscounted,
            ),
            const SizedBox(width: 6),
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                'for ${bookingInfo.numberOfNights} nights',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),

        // Date range and guests
        Row(
          children: [
            Text(
              bookingInfo.dateRangeFormatted,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 11,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '| ${bookingInfo.numberOfGuests} guests',
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: 11,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.open_in_new,
              size: 12,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ],
    );
  }

  /// Builds the Reserve button
  Widget _buildReserveButton() {
    return ElevatedButton(
      onPressed: onReserve,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        elevation: 0,
      ),
      child: Text(
        'Reserve',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Formats price with Indian numbering system
  String _formatPrice(double price) {
    final priceStr = price.toStringAsFixed(0);
    final length = priceStr.length;

    if (length <= 3) return priceStr;

    // Indian numbering system: 1,00,000
    String formatted = '';
    int count = 0;
    bool firstComma = false;

    for (int i = length - 1; i >= 0; i--) {
      if (!firstComma && count == 3) {
        formatted = ',${formatted}';
        count = 0;
        firstComma = true;
      } else if (firstComma && count == 2 && i > 0) {
        formatted = ',${formatted}';
        count = 0;
      }
      formatted = priceStr[i] + formatted;
      count++;
    }

    return formatted;
  }
}
