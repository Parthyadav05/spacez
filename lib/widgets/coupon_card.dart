import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/coupon.dart';

/// A reusable widget that displays a coupon card with price tag and details
class CouponCard extends StatelessWidget {
  final Coupon coupon;
  final VoidCallback? onApply;
  final VoidCallback? onReadMore;

  const CouponCard({
    Key? key,
    required this.coupon,
    this.onApply,
    this.onReadMore,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withOpacity(0.8),
        border: Border.all(
          color: AppColors.border.withOpacity(0.3),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPriceTag(),
            _buildDashedDivider(),
            Expanded(
              child: _buildCouponDetails(),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds a vertical dashed line separator
  Widget _buildDashedDivider() {
    return Container(
      margin: const EdgeInsets.only(left: 0, right: 10),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: CustomPaint(
        painter: _DashedLinePainter(),
        child: const SizedBox(width: 2),
      ),
    );
  }

  /// Builds the left price tag section
  Widget _buildPriceTag() {
    return Container(
      width: 90,
      decoration: const BoxDecoration(
        color: AppColors.primary,

      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Rupee symbol
          Transform.rotate(
            angle: -1.5708, // -90 degrees in radians
            child: Text(
              '₹${_formatPrice(coupon.priceTag)}',
              style: AppTextStyles.couponPrice,
              maxLines: 1,
              softWrap: false,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the right details section
  Widget _buildCouponDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and Apply button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                coupon.title,
                style: AppTextStyles.heading3,
              ),
              _buildApplyButton(),
            ],
          ),
          const SizedBox(height: 8),

          // Description
          Text(
            coupon.description,
            style: AppTextStyles.body,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),

          // Horizontal divider
          Container(
            height: 1,
            color: AppColors.border.withOpacity(0.5),
          ),
          const SizedBox(height: 12),

          // Read more link
          GestureDetector(
            onTap: onReadMore,
            child: Text(
              'Read more',
              style: AppTextStyles.link,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the Apply button
  Widget _buildApplyButton() {
    return InkWell(
      onTap: onApply,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_offer_outlined,
              size: 16,
              color: AppColors.primary,
            ),
            const SizedBox(width: 4),
            Text(
              'Apply',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Formats price to show commas for thousands
  String _formatPrice(double price) {
    final priceStr = price.toStringAsFixed(0);
    final length = priceStr.length;

    if (length <= 3) return priceStr;

    // Indian numbering system: 6,900 or 1,00,000
    String formatted = '';
    int count = 0;

    for (int i = length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        formatted = ',${formatted}';
      }
      formatted = priceStr[i] + formatted;
      count++;
    }

    return formatted;
  }
}

/// Custom painter for drawing a vertical dashed line
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.borderBrandProminent
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashHeight = 12.0;
    const dashSpace = 6.0;
    double startY = 0;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(1, startY),
        Offset(1, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
