import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/coupon.dart';
import '../models/booking_info.dart';
import '../widgets/coupon_card.dart';
import '../widgets/booking_bottom_bar.dart';

/// Main page that displays coupons and booking information
class CouponsPage extends StatefulWidget {
  const CouponsPage({Key? key}) : super(key: key);

  @override
  State<CouponsPage> createState() => _CouponsPageState();
}

class _CouponsPageState extends State<CouponsPage> {
  // Sample data - in a real app, this would come from a service/API
  late final List<Coupon> standardCoupons;
  late final List<Coupon> paymentOffers;
  late final BookingInfo bookingInfo;

  @override
  void initState() {
    super.initState();
    _initializeSampleData();
  }

  void _initializeSampleData() {
    standardCoupons = [
      Coupon.sample(
        id: '1',
        title: 'LONGSTAY',
        description: '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
        priceTag: 6900,
        type: CouponType.standard,
      ),
      Coupon.sample(
        id: '2',
        title: 'LONGSTAY',
        description: '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
        priceTag: 6900,
        type: CouponType.standard,
      ),
    ];

    paymentOffers = [
      Coupon.sample(
        id: '3',
        title: 'LONGSTAY',
        description: '15% off when you book for 5 days or more and 20% off when you book for 30 days or more.',
        priceTag: 6900,
        type: CouponType.payment,
      ),
    ];

    bookingInfo = BookingInfo.sample();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildTopBar(),
          _buildPageHeader(),
          Expanded(child: _buildBody()),
        ],
      ),
      bottomNavigationBar: BookingBottomBar(
        bookingInfo: bookingInfo,
        onReserve: _handleReserve,
        showRewardsMessage: true,
      ),
    );
  }

  /// Builds the top bar with SPACEZ logo
  Widget _buildTopBar() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 16,
        right: 16,
        bottom: 12,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                Icons.home_outlined,
                color: AppColors.primary,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                'SPACEZ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          IconButton(
            icon: Icon(Icons.menu, color: AppColors.textPrimary),
            onPressed: _handleMenuPressed,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  /// Builds the page header with back button and title
  Widget _buildPageHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 8),
          Text(
            'Coupons',
            style: AppTextStyles.heading2,
          ),
        ],
      ),
    );
  }

  /// Builds the body content
  Widget _buildBody() {
    return ListView(
      children: [
        // Standard coupons
        ...standardCoupons.map(
          (coupon) => CouponCard(
            coupon: coupon,
            onApply: () => _handleApplyCoupon(coupon),
            onReadMore: () => _handleReadMore(coupon),
          ),
        ),

        const SizedBox(height: 24),

        // Payment offers section header
        _buildSectionHeader('Payment offers:'),

        const SizedBox(height: 8),

        // Payment offer coupons
        ...paymentOffers.map(
          (coupon) => CouponCard(
            coupon: coupon,
            onApply: () => _handleApplyCoupon(coupon),
            onReadMore: () => _handleReadMore(coupon),
          ),
        ),

        // Add bottom padding to account for bottom bar
        const SizedBox(height: 16),
      ],
    );
  }

  /// Builds a section header
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: AppTextStyles.heading3,
      ),
    );
  }

  // Event handlers
  void _handleApplyCoupon(Coupon coupon) {
    // Show a snackbar to confirm coupon application
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Coupon "${coupon.title}" applied!'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // In a real app, you would update the booking info with the applied coupon
    // and recalculate the discounted price
  }

  void _handleReadMore(Coupon coupon) {
    // Show a bottom sheet or navigate to coupon details
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => _buildCouponDetailsSheet(coupon),
    );
  }

  void _handleReserve() {
    // Navigate to booking confirmation or payment page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Proceeding to reservation...'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // In a real app, you would navigate to the next screen
    // Navigator.of(context).push(MaterialPageRoute(...));
  }

  void _handleMenuPressed() {
    // Open menu or navigation drawer
  }

  /// Builds the coupon details bottom sheet
  Widget _buildCouponDetailsSheet(Coupon coupon) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                coupon.title,
                style: AppTextStyles.heading2,
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Coupon Details',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: 8),
          Text(
            coupon.description,
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 16),
          Text(
            'Terms & Conditions',
            style: AppTextStyles.heading3,
          ),
          const SizedBox(height: 8),
          Text(
            '• Valid for new bookings only\n'
            '• Cannot be combined with other offers\n'
            '• Discount applies to base price only\n'
            '• Subject to availability',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _handleApplyCoupon(coupon);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Apply Coupon',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
