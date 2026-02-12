import 'package:customer/core/general_widgets/custom_appbar.dart';
import 'package:customer/core/general_widgets/custom_button_widget.dart';
import 'package:customer/core/general_widgets/show_snackbar.dart';
import 'package:customer/core/styles/colorsRes.dart';
import 'package:customer/core/utils/date_time_fromatter_booking.dart';
import 'package:customer/utils/box_shadow.dart';
import 'package:customer/utils/headings.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_cubit.dart';
import 'package:customer/view/bookings/booking/bloc/booking_detail_states.dart';
import 'package:customer/view/home/driver/rating_stars_screen.dart';
import 'package:customer/view/home/widgets/network_image.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_cubit.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_state.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/routes/routes_constant.dart';
import '../../core/share_preference.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../coupons/bloc/cubit/coupons_cubit.dart';
import '../coupons/bloc/states/coupons_state.dart';
import '../coupons/view/booking_coupons.dart';
import '../coupons/view/coupons.dart';
import 'booking/bloc/confirmBooking_cubit.dart';
import 'booking/view/booking_loader.dart';
import 'booking_success_dilogue.dart';
import 'coupon_widgets.dart';

class BookingDetailsPage extends StatefulWidget {
  final String? bookingId;

  const BookingDetailsPage({super.key, required this.bookingId});

  @override
  State<BookingDetailsPage> createState() => _BookingDetailsPageState();
}

class _BookingDetailsPageState extends State<BookingDetailsPage> {
  bool _isExpanded = false;
  int _selectedPayment = 3;
  int? selectPayDriverType = 2;
  bool isCouponApplied = false;
  bool showCouponBooking = false;
  String? couponLength;
  String? selectedCouponId;
  String? selectedPaymentOption;
  String? selectedPaymentId;
  String? finalPayment;
  String selectedPaymentText = '';
  late CouponsCubit couponsCubit;
  bool payModeOpen = false;
  int? paymentId;

  void payModeToggle() {
    setState(() {
      payModeOpen = !payModeOpen;
    });
  }

  void couponApply() {
    setState(() {
      isCouponApplied = !isCouponApplied;
    });
  }

  @override
  void initState() {
    couponsCubit = context.read<CouponsCubit>();
    initial();

    super.initState();
  }

  _showHideCoupons() {
    setState(() {
      showCouponBooking = !showCouponBooking;
      selectedPaymentText = "Pay Full Payment";
    });
  }

  Future<void> initial() async {
    final cubitBooking = context.read<BookingDetailCubit>();
    final couponCubit = context.read<CouponsCubit>();
    final userId = GlobalUser.userData?.id ?? 'N/A';
    final bookingId = widget.bookingId ?? 'N/A';
    print('booking id is $bookingId');
    context.read<WalletBalCubit>().getWalletBal(userId);
    couponCubit.getCoupons(userId, bookingId);
    couponCubit.clearCoupon();
    isCouponApplied = false;
    cubitBooking.getBookingDetail(userId, bookingId).then((value) {
      cubitBooking.isCoupon = false;
      _selectedPayment = 3;
    });
    selectedPaymentText = "Pay Full Payment";
  }

  @override
  Widget build(BuildContext context) {
    final selectedCoupon = context.read<CouponsCubit>();
    final cubitBookingDetail = context.read<BookingDetailCubit>();
    return RefreshIndicator(
      backgroundColor: ColorsRes.buttonColor,
      color: Colors.white,
      onRefresh: () async {
        await initial();
      },
      child: Scaffold(
        appBar: CustomAppbar(screenName: 'Booking Detail', showActions: true),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SafeArea(
            child: BlocBuilder<BookingDetailCubit, BookingDetailState>(
              builder: (context, state) {
                final cubit = context.read<BookingDetailCubit>();

                if (state is BookingDetailLoadingState) {
                  return BookingDetailLoader();
                }
                if (state is BookingDetailErrorState) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/online-booking.png'),
                        SizedBox(height: 10),
                        CustomText(
                          text: state.error,
                          color: Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  );
                }
                if (state is BookingDetailLoadedState) {
                  final bookingDetail = state.bookingDetailModel;
                  final bookingDetailData = bookingDetail?.data;
                  final paymentOptions = bookingDetail?.paymentOptions;
                  if (paymentOptions != null && paymentOptions.isNotEmpty) {
                    // ✅ Set default payment option only once (if not already set)
                    selectedPaymentOption ??= paymentOptions.last.type ?? "N/A";
                    selectedPaymentId ??= paymentOptions.last.id ?? "N/A";

                    print(
                      'booking detail selectedpayment Id and selectedPaymentOption is $selectedPaymentId -->$selectedPaymentOption',
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _cityRow(
                              icon: Icons.my_location,
                              title: "From city",
                              subtitle:
                                  bookingDetailData?.pickupAddress ??
                                  "XXXXX, XXXXXX",
                            ),

                            const SizedBox(height: 12),
                            Visibility(
                              child: _cityRow(
                                icon: Icons.location_on,
                                title: "To City",
                                subtitle:
                                    bookingDetailData?.dropAddress ??
                                    "XXXXX, XXXXX",
                              ),
                            ),
                            const Divider(height: 24),
                            Visibility(
                              visible:
                                  bookingDetailData?.tripType == "outstation"
                                      ? true
                                      : false,
                              child: Text.rich(
                                TextSpan(
                                  text: "Route: ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                  children: [
                                    TextSpan(
                                      text:
                                          bookingDetailData?.routeCities ??
                                          'N/A',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                CustomText(
                                  text:
                                      bookingDetailData?.pickupDate ?? 'XXXXX',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                                SizedBox(width: 5),
                                CustomText(
                                  text:
                                      '--> ${bookingDetailData?.pickupTime ?? 'XXXXX'}',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text.rich(
                              TextSpan(
                                text: "Trip Type: ",
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                                children: [
                                  TextSpan(
                                    text:
                                        bookingDetailData?.tripType ?? "XXXXX",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Driver Details
                      _sectionTitle("Driver Details"),
                      _card(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  height: 56,
                                  width: 56,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color:
                                        Colors
                                            .grey, // optional background color while loading
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: CustomCachedNetworkImage(
                                    imageUrl:
                                        bookingDetailData?.vendorProfileImage ??
                                        '',
                                    fit: BoxFit.cover,
                                    placeholder: Center(
                                      child: CupertinoActivityIndicator(),
                                    ),
                                    errorWidget: Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        size: 28,
                                        color: Colors.grey.shade400,
                                      ),
                                    ),
                                  ),
                                ),

                                Gap(10.w),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text:
                                          bookingDetailData?.vendorName ??
                                          "XXXXXXX",
                                      maxLines: 1,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    Gap(5.h),
                                    RatingStars(
                                      rating:
                                          bookingDetailData?.rating ?? 'N/A',
                                    ),

                                    Gap(5.h),
                                    CustomText(
                                      text: "Driver",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CustomText(
                                  text: "Completed Rides",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                SizedBox(height: 4),
                                CustomText(
                                  text:
                                      bookingDetailData?.totalCompletedRides ??
                                      'N/A',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Gap(20.h),

                      // Coupons
                      BlocConsumer<CouponsCubit, CouponsBaseState>(
                        builder: (context, state) {
                          if (state is CouponsLoadedState) {
                            final modelResponse = state.couponModel;
                            final couponData = modelResponse.data;

                            if (modelResponse.status == true) {
                              return isCouponApplied == true
                                  ? Card(
                                    color: Colors.white,
                                    elevation: 4,
                                    child: Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(13),
                                        color: Colors.white,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 5,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                CustomText(
                                                  text: "Selected Coupon -->",
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12,
                                                  color: Colors.grey,
                                                ),
                                                SizedBox(width: 10),
                                                CustomText(
                                                  text:
                                                      '${context.read<CouponsCubit>().selectedCouponCode}' ??
                                                      '',
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      ColorsRes.walletBalGreen,
                                                  fontSize: 12,
                                                ),
                                                Spacer(),
                                                Icon(
                                                  Icons.check_circle,
                                                  color:
                                                      ColorsRes.walletBalGreen,
                                                  size: 16,
                                                ),
                                              ],
                                            ),
                                            CustomText(
                                              text: "(Applied)",
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                              color: Colors.grey,
                                            ),
                                            SizedBox(height: 10),

                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              mainAxisSize: MainAxisSize.max,

                                              children: [
                                                TextButton(
                                                  style: TextButton.styleFrom(
                                                    padding: EdgeInsets.zero,
                                                    // Removes inner padding
                                                    minimumSize: Size.zero,
                                                    // Removes default minimum size
                                                    tapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                    // Shrinks touch area
                                                    alignment:
                                                        Alignment
                                                            .center, // Optional: centers the child
                                                  ),
                                                  onPressed: () {
                                                    final couponsCubit =
                                                        context
                                                            .read<
                                                              CouponsCubit
                                                            >();

                                                    setState(() {
                                                      isCouponApplied = false;
                                                    });
                                                    final currentAmount =
                                                        cubit.payableAmount ??
                                                        '0'; // adjust your key

                                                    couponsCubit.removeCoupon(
                                                      currentAmount,
                                                      context,
                                                    );

                                                    print(
                                                      'isCoupon applie $isCouponApplied',
                                                    );
                                                  },
                                                  child: CustomText(
                                                    text: 'Remove',
                                                    color: Colors.red,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  : isCouponApplied == false
                                  ? Card(
                                    color: Colors.white,
                                    elevation: 4,
                                    child: Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 5,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(13),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            CustomText(
                                              text: "Select Coupons Available",
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                            ),
                                            SizedBox(height: 5),

                                            TextButton(
                                              style: TextButton.styleFrom(
                                                padding: EdgeInsets.zero,
                                                minimumSize: Size.zero,
                                                tapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                                // Shrinks touch area
                                                alignment: Alignment.center,
                                              ),
                                              onPressed: () {
                                                context.push(
                                                  RoutesConstant
                                                      .BOOKING_COUPONS,
                                                );
                                              },
                                              child: Row(
                                                children: [
                                                  CustomText(
                                                    text: 'View All',
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  SizedBox(width: 5),
                                                  Icon(
                                                    Icons.arrow_forward_ios,
                                                    color: Colors.grey,
                                                    size: 10,
                                                  ),
                                                ],
                                              ),
                                            ),

                                            SizedBox(height: 5),
                                            Row(
                                              children: [
                                                CustomText(
                                                  text:
                                                      '${couponData?[0].couponCode}-->' ??
                                                      '',
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.grey,
                                                  fontSize: 12,
                                                ),
                                                TextButton(
                                                  style: TextButton.styleFrom(
                                                    padding: EdgeInsets.zero,
                                                    minimumSize: Size.zero,
                                                    tapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                    // Shrinks touch area
                                                    alignment: Alignment.center,
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      isCouponApplied = true;
                                                    });

                                                    context
                                                        .read<CouponsCubit>()
                                                        .applyCoupon(
                                                          couponData?[0].id ??
                                                              'N/A',
                                                          couponData?[0]
                                                                  .couponCode ??
                                                              'N/A',
                                                          couponData?[0]
                                                                  .amount ??
                                                              'N/A',
                                                          context,
                                                        );
                                                  },
                                                  child: CustomText(
                                                    text:
                                                        isCouponApplied
                                                            ? 'Applied'
                                                            : 'Apply',
                                                    color:
                                                        ColorsRes
                                                            .walletBalGreen,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  : SizedBox.shrink();
                            } else {
                              return SizedBox.shrink();
                            }
                          }
                          return SizedBox.shrink();
                        },
                        listener: (
                          BuildContext context,
                          CouponsBaseState state,
                        ) {
                          if (state is CouponsLoadedState &&
                              state.isCouponApplied == true) {
                            final couponAmount =
                                double.tryParse(
                                  state.appliedCouponAmount ?? '0.0',
                                ) ??
                                0.0;
                            final bookingCubit =
                                context.read<BookingDetailCubit>();

                            bookingCubit.applyCouponDiscount(
                              state.appliedCouponAmount ?? '0.0',
                            );

                            print('✅ Coupon discount applied: ₹$couponAmount');
                          }
                        },
                      ),
                      Gap(10.h),

                      // payment mode sections
                      _sectionTitle("Fare Summary"),

                      Gap(20.h),
                      Card(
                        elevation: 5.0,
                        color: Colors.white,
                        child: Theme(
                          data: Theme.of(
                            context,
                          ).copyWith(dividerColor: Colors.transparent),
                          child: Padding(
                            padding: const EdgeInsets.only(left:10.0,right: 10,top: 5,bottom: 5),
                            child: ExpansionTile(
                              iconColor: Colors.grey,
                              onExpansionChanged: (expanded) {
                                setState(() => _isExpanded = expanded);
                              },
                              tilePadding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 0,
                              ),
                              childrenPadding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 0,
                              ),

                              trailing: Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: AnimatedRotation(
                                  turns: _isExpanded ? 0.5 : 0.0,
                                  duration: const Duration(milliseconds: 200),
                                  child: const Icon(
                                    Icons.keyboard_arrow_down,
                                    color: Colors.grey,
                                    size: 24,
                                  ),
                                ),
                              ),

                              title: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                // aligns to top
                                children: [
                                  // LEFT SIDE (Texts)
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.comment_bank,
                                            color: ColorsRes.walletBalGreen,
                                            size: 18,
                                          ),
                                          SizedBox(width: 4),

                                          CustomText(
                                            text: 'To Pay',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),

                                          SizedBox(width: 5),
                                          CustomText(
                                            text:
                                                '₹${bookingDetailData?.bookingAmount?.split('.')[0]}',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color:
                                                isCouponApplied
                                                    ? Colors.red
                                                    : Colors.black54,
                                            decoration:
                                                isCouponApplied
                                                    ? TextDecoration.lineThrough
                                                    : TextDecoration.none,
                                          ),
                                          SizedBox(width: 5),
                                          isCouponApplied
                                              ? CustomText(
                                                text:
                                                    '₹${cubit.payableAmount.split('.')[0]}',
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              )
                                              : SizedBox.shrink(),
                                        ],
                                      ),
                                      Gap(5.h),
                                      isCouponApplied
                                          ? CustomText(
                                            text:
                                                '₹${context.read<CouponsCubit>().selectedCouponAmount} saved on the total!',
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: ColorsRes.walletBalGreen,
                                          )
                                          : CustomText(
                                            text: 'Incl. taxes & charges',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    ],
                                  ),
                                ],
                              ),

                              children: [
                                DottedBorder(
                                  color: Colors.grey,
                                  strokeWidth: 1,
                                  dashPattern: [8, 4],
                                  customPath:
                                      (size) =>
                                          Path()
                                            ..moveTo(0, size.height)
                                            ..relativeLineTo(size.width, 0),
                                  child: Container(),
                                ),
                                Gap(15.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: 'Total',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                    CustomText(
                                      text:
                                          '₹${bookingDetailData?.bookingAmount?.split('.')[0]}',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                                Gap(12.h),
                                DottedBorder(
                                  color: Colors.grey,
                                  strokeWidth: 1,
                                  dashPattern: [8, 4],
                                  customPath:
                                      (size) =>
                                          Path()
                                            ..moveTo(0, size.height)
                                            ..relativeLineTo(size.width, 0),
                                  child: Container(),
                                ),
                                Gap(12.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: 'Coupon Discount',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                    CustomText(
                                      text:
                                          isCouponApplied
                                              ? '-₹${context.read<CouponsCubit>().selectedCouponAmount ?? '0'}'
                                              : '₹0',
                                      fontWeight: FontWeight.w500,
                                      color: ColorsRes.walletBalGreen,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                                Gap(12.h),
                                DottedBorder(
                                  color: Colors.grey,
                                  strokeWidth: 1,
                                  dashPattern: [8, 4],
                                  customPath:
                                      (size) =>
                                          Path()
                                            ..moveTo(0, size.height)
                                            ..relativeLineTo(size.width, 0),
                                  child: Container(),
                                ),
                                Gap(12.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: 'Platform Fee',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                    CustomText(
                                      text: '₹0',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                                Gap(12.h),
                                DottedBorder(
                                  color: Colors.grey,
                                  strokeWidth: 1,
                                  dashPattern: [8, 4],
                                  customPath:
                                      (size) =>
                                          Path()
                                            ..moveTo(0, size.height)
                                            ..relativeLineTo(size.width, 0),
                                  child: Container(),
                                ),
                                Gap(12.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: 'GST Amount',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black54,
                                    ),
                                    CustomText(
                                      text: '₹0',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                                Gap(12.h),
                                DottedBorder(
                                  color: Colors.grey,
                                  strokeWidth: 1,
                                  dashPattern: [8, 4],
                                  customPath:
                                      (size) =>
                                          Path()
                                            ..moveTo(0, size.height)
                                            ..relativeLineTo(size.width, 0),
                                  child: Container(),
                                ),
                                Gap(12.h),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomText(
                                      text: 'To Pay',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                    CustomText(
                                      text:
                                          '₹${cubit.payableAmount.split('.')[0]}',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                                Gap(12.h),
                                // ListView.builder(
                                // itemCount: paymentOptions?.length ?? 0,
                                // physics: NeverScrollableScrollPhysics(),
                                // shrinkWrap: true,
                                // itemBuilder: (context, index) {
                                // if (paymentOptions == null ||
                                // paymentOptions.isEmpty) {
                                // return const SizedBox.shrink();
                                // }
                                //
                                //
                                // final paymentData = paymentOptions[index];
                                //
                                // paymentId =
                                // int.tryParse(paymentData.id ?? '') ?? 0;
                                // return RadioListTile(
                                // visualDensity: VisualDensity.compact,
                                // dense: true,
                                // contentPadding: EdgeInsets.zero,
                                // value: paymentId,
                                // groupValue: _selectedPayment,
                                // activeColor: ColorsRes.appColor,
                                //
                                // onChanged: (val) {
                                // final paymentData = paymentOptions[index];
                                //
                                // setState(() {
                                // _selectedPayment = val as int;
                                // if(paymentData.type == "part"){
                                //   selectedPaymentText = 'Pay Part Payment';
                                // }else if(paymentData.type == "driver"){
                                //   selectedPaymentText = 'Pay To Driver';
                                // }else{
                                //   selectedPaymentText = 'Pay Full Payment';
                                // }
                                //
                                // selectedPaymentOption = paymentData.type;
                                // selectedPaymentId = paymentData.id;
                                // });
                                //
                                // print('select paymentoption and id is $selectedPaymentOption ---> $selectedPaymentId');
                                //
                                // // 👇 First update the base payable amount
                                // cubit.updatePayableAmount(paymentData.amount ?? '0.00');
                                //
                                // // 👇 Then re-apply coupon discount if coupon is applied
                                // final couponAmount = context.read<CouponsCubit>().selectedCouponAmount;
                                // if (couponAmount != null && couponAmount.isNotEmpty && couponAmount != '0.0') {
                                // cubit.applyCouponDiscount(couponAmount);
                                // print('✅ Re-applied coupon after payment change: ₹$couponAmount');
                                // }
                                //
                                //
                                // },
                                // title: CustomText(
                                // text:
                                // paymentData.title ??
                                // "Make Part Payment Now",
                                // fontWeight: FontWeight.w500,
                                // fontSize: 12,
                                // color:
                                // _selectedPayment == paymentId
                                // ? Colors.black
                                //     : Colors.grey,
                                // ),
                                // subtitle: CustomText(
                                // text:
                                // "₹${paymentData.amount?.split('.')[0] ?? '0.00'}",
                                // fontSize: 10,
                                // fontWeight: FontWeight.w400,
                                // color:
                                // _selectedPayment == paymentId
                                // ? Colors.black87
                                //     : Colors.grey,
                                // ),
                                // );
                                // },
                                // ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      Gap(20.h),
                      Row(
                        children: [
                          Icon(Icons.info_outline_rounded),
                          Gap(10.w),
                          CustomText(
                            text: "Fare may vary based on Route & Time",
                            fontWeight: FontWeight.w400,
                            fontSize: 10,
                          ),
                        ],
                      ),

                      Gap(20.h),

                      DottedBorder(
                        color: Colors.grey,
                        strokeWidth: 1,
                        dashPattern: [8, 4],
                        customPath:
                            (size) =>
                                Path()
                                  ..moveTo(0, size.height)
                                  ..relativeLineTo(size.width, 0),
                        child: Container(),
                      ),
                      Gap(20.h),

                      // Total
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.payment, size: 18),
                                  SizedBox(width: 5),

                                  TextButton(
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 2,
                                        vertical: 2,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize
                                              .shrinkWrap, // Shrinks touch area
                                      alignment: Alignment.center,
                                    ),
                                    onPressed: () {
                                      payModeToggle();
                                      showDialog(
                                        context: context,
                                        builder:
                                            (_) => Dialog(
                                              backgroundColor: Colors.white,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 15.0,
                                                      vertical: 20.0,
                                                    ),
                                                child: SizedBox(
                                                  width:
                                                      MediaQuery.of(
                                                        context,
                                                      ).size.width *
                                                      0.8,

                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: Divider(
                                                              endIndent: 8,
                                                              thickness: 1,
                                                            ),
                                                          ),
                                                          CustomText(
                                                            text:
                                                                'Payment Mode',
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontSize: 16,
                                                          ),
                                                          Expanded(
                                                            child: Divider(
                                                              indent: 8,
                                                              thickness: 1,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 30),
                                                      StatefulBuilder(
                                                        builder: (
                                                          BuildContext context,
                                                          StateSetter
                                                          setStateDialog,
                                                        ) {
                                                          return ListView.separated(
                                                            itemCount:
                                                                paymentOptions
                                                                    ?.length ??
                                                                0,
                                                            physics:
                                                                NeverScrollableScrollPhysics(),
                                                            shrinkWrap: true,
                                                            itemBuilder: (
                                                              context,
                                                              index,
                                                            ) {
                                                              if (paymentOptions ==
                                                                      null ||
                                                                  paymentOptions
                                                                      .isEmpty) {
                                                                return const SizedBox.shrink();
                                                              }

                                                              final paymentData =
                                                                  paymentOptions[index];
                                                              final paymentId =
                                                                  int.tryParse(
                                                                    paymentData
                                                                            .id ??
                                                                        '',
                                                                  ) ??
                                                                  0;
                                                              final isSelected =
                                                                  _selectedPayment ==
                                                                  paymentId;

                                                              return GestureDetector(
                                                                onTap: () {
                                                                  // Handle selection logic
                                                                  final paymentData =
                                                                      paymentOptions[index];
                                                                  setStateDialog(() {
                                                                    _selectedPayment =
                                                                        paymentId;
                                                                  });
                                                                  setState(() {
                                                                    if (paymentData
                                                                            .type ==
                                                                        "part") {
                                                                      selectedPaymentText =
                                                                          'Pay Part Payment';
                                                                    } else if (paymentData
                                                                            .type ==
                                                                        "driver") {
                                                                      selectedPaymentText =
                                                                          'Pay To Driver';
                                                                    } else {
                                                                      selectedPaymentText =
                                                                          'Pay Full Payment';
                                                                    }

                                                                    selectedPaymentOption =
                                                                        paymentData
                                                                            .type;
                                                                    selectedPaymentId =
                                                                        paymentData
                                                                            .id;
                                                                  });

                                                                  cubit.updatePayableAmount(
                                                                    paymentData
                                                                            .amount ??
                                                                        '0.00',
                                                                  );

                                                                  final couponAmount =
                                                                      context
                                                                          .read<
                                                                            CouponsCubit
                                                                          >()
                                                                          .selectedCouponAmount;
                                                                  if (couponAmount !=
                                                                          null &&
                                                                      couponAmount
                                                                          .isNotEmpty &&
                                                                      couponAmount !=
                                                                          '0.0') {
                                                                    cubit.applyCouponDiscount(
                                                                      couponAmount,
                                                                    );
                                                                    print(
                                                                      '✅ Re-applied coupon after payment change: ₹$couponAmount',
                                                                    );
                                                                  }
                                                                },
                                                                child: Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    // Left icon or image
                                                                    Container(
                                                                      height:
                                                                          36,
                                                                      width: 36,
                                                                      decoration: BoxDecoration(
                                                                        color: ColorsRes
                                                                            .appColor
                                                                            .withOpacity(
                                                                              0.1,
                                                                            ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              8,
                                                                            ),
                                                                      ),
                                                                      child: Icon(

                                                                     index==0?LucideIcons.wallet:index==1?LucideIcons.user:   Icons
                                                                            .monetization_on_rounded,
                                                                        color:
                                                                           Colors.black,
                                                                        size:
                                                                            20,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      width: 10,
                                                                    ),

                                                                    // Middle column with title, subtitle, and button
                                                                    Expanded(
                                                                      child: Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          CustomText(
                                                                            text:
                                                                                paymentData.title ??
                                                                                "Make Part Payment Now",
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontSize:
                                                                                12,
                                                                            color:
                                                                                Colors.black,
                                                                          ),
                                                                          const SizedBox(
                                                                            height:
                                                                                4,
                                                                          ),
                                                                          CustomText(
                                                                            text:
                                                                                "₹${paymentData.amount?.split('.')[0] ?? '0.00'}",
                                                                            fontWeight:
                                                                                FontWeight.w400,
                                                                            fontSize:
                                                                                10,
                                                                            color:
                                                                                isSelected
                                                                                    ? Colors.black87
                                                                                    : Colors.grey,
                                                                          ),

                                                                          // Button only when selected
                                                                          if (isSelected) ...[
                                                                            const SizedBox(
                                                                              height:
                                                                                  10,
                                                                            ),
                                                                            SizedBox(
                                                                              width:
                                                                                  double.infinity,
                                                                              child: BlocBuilder<
                                                                                WalletBalCubit,
                                                                                WalletBalanceState
                                                                              >(
                                                                                builder: (
                                                                                  context,
                                                                                  state,
                                                                                ) {
                                                                                  if (state
                                                                                      is WalletBalanceLoadedState) {
                                                                                    final walletData =
                                                                                        state.walletBalanceModel;
                                                                                    final walletBalance =
                                                                                        walletData.data;
                                                                                    final String balanceStr = walletBalance.toString().replaceAll(
                                                                                      RegExp(
                                                                                        r'[^\d.]',
                                                                                      ),
                                                                                      '',
                                                                                    );
                                                                                    final double balance =
                                                                                        double.tryParse(
                                                                                          balanceStr,
                                                                                        ) ??
                                                                                        0.0;

                                                                                    // Clean and parse payable safely
                                                                                    final String payableStr = cubit.payableAmount.toString().replaceAll(
                                                                                      RegExp(
                                                                                        r'[^\d.]',
                                                                                      ),
                                                                                      '',
                                                                                    );
                                                                                    final double payableValue =
                                                                                        double.tryParse(
                                                                                          payableStr,
                                                                                        ) ??
                                                                                        0.0;
                                                                                    final double couponValue =
                                                                                        double.tryParse(
                                                                                          selectedCoupon.selectedCouponData?.amount ??
                                                                                              '0.0',
                                                                                        ) ??
                                                                                        0.0;

                                                                                    final double payable =
                                                                                        payableValue -
                                                                                        couponValue;

                                                                                    print(
                                                                                      'Payable: $payable, Wallet Balance: $balance',
                                                                                    );

                                                                                    return ElevatedButton(
                                                                                      onPressed: () async {
                                                                                        final vendorData =
                                                                                            SharePreference.getSelectedVendorData();
                                                                                        final bookingId =
                                                                                            vendorData?["booking_id"] ??
                                                                                            'N/A';
                                                                                        print(
                                                                                          'booking id is at booking detail screen $bookingId',
                                                                                        );
                                                                                        final betId =
                                                                                            vendorData?["bet_id"] ??
                                                                                            'N/A';
                                                                                        final fareId =
                                                                                            vendorData?["fare_id"] ??
                                                                                            'N/A';
                                                                                        final baseFare =
                                                                                            vendorData?["base_fare"] ??
                                                                                            'N/A';
                                                                                        final gstAmt =
                                                                                            vendorData?["gst_amount"] ??
                                                                                            'N/A';
                                                                                        final totalFare =
                                                                                            vendorData?["amount"] ??
                                                                                            'N/A';
                                                                                        selectedCoupon.selectedCouponData;
                                                                                        print(
                                                                                          'selectedPayment value is $_selectedPayment',
                                                                                        );
                                                                                        if (payable >
                                                                                                balance &&
                                                                                            _selectedPayment !=
                                                                                                2) {
                                                                                          final double difference =
                                                                                              balance -
                                                                                              payable;
                                                                                          print(
                                                                                            "Amount to Pay: ₹$difference",
                                                                                          );
                                                                                          final double amount =
                                                                                              difference.abs();
                                                                                          print(
                                                                                            'difference amount $amount',
                                                                                          );
                                                                                          context.push(
                                                                                            RoutesConstant.MY_WALLET,
                                                                                            extra: {
                                                                                              "customerId":
                                                                                                  GlobalUser.userData?.id ??
                                                                                                  "N/A",
                                                                                              "rechargeAmount":
                                                                                                  amount.toString(),
                                                                                              "bookingId":
                                                                                                  bookingId,
                                                                                              "betId":
                                                                                                  betId,
                                                                                              "couponIds":
                                                                                                  context
                                                                                                      .read<
                                                                                                        CouponsCubit
                                                                                                      >()
                                                                                                      .selectedCouponIds ??
                                                                                                  'N/A',
                                                                                              "baseFare":
                                                                                                  baseFare,
                                                                                              "gstAmt":
                                                                                                  gstAmt,
                                                                                              "totalFare":
                                                                                                  totalFare,
                                                                                              "paymentOptions":
                                                                                                  selectedPaymentOption,
                                                                                              "paymentOptionId":
                                                                                                  selectedPaymentId,
                                                                                              "payableAmount":
                                                                                                  cubit.payableAmount,
                                                                                            },
                                                                                          );
                                                                                        } else if (_selectedPayment ==
                                                                                            2) {
                                                                                          final response = await context
                                                                                              .read<
                                                                                                ConfirmBookingCubit
                                                                                              >()
                                                                                              .getConfirmBooking(
                                                                                                GlobalUser.userData?.id ??
                                                                                                    "",
                                                                                                "",
                                                                                                bookingId,
                                                                                                betId,
                                                                                                context
                                                                                                        .read<
                                                                                                          CouponsCubit
                                                                                                        >()
                                                                                                        .selectedCouponIds ??
                                                                                                    '',

                                                                                                baseFare,
                                                                                                gstAmt,
                                                                                                totalFare,
                                                                                                selectedPaymentOption ??
                                                                                                    "",
                                                                                                selectedPaymentId ??
                                                                                                    "",
                                                                                                cubit.payableAmount,
                                                                                                context,
                                                                                              );
                                                                                          final result =
                                                                                              response.toJson();
                                                                                          print(
                                                                                            "✅ Full booking response when option is driver: ${response.toJson()}",
                                                                                          );
                                                                                        } else {
                                                                                          context.push(
                                                                                            RoutesConstant.REVIEW_PAY_SCREEN,
                                                                                            extra: {
                                                                                              'bookingId':
                                                                                                  bookingId,
                                                                                              'paymentOptionType':
                                                                                                  selectedPaymentOption,
                                                                                              'paymentOptionId':
                                                                                                  selectedPaymentId,
                                                                                            },
                                                                                          );
                                                                                        }
                                                                                      },
                                                                                      style: ElevatedButton.styleFrom(
                                                                                        backgroundColor:
                                                                                            ColorsRes.walletBalGreen,
                                                                                        foregroundColor:
                                                                                            Colors.white,
                                                                                        padding: const EdgeInsets.symmetric(
                                                                                          vertical:
                                                                                              10,
                                                                                        ),
                                                                                        shape: RoundedRectangleBorder(
                                                                                          borderRadius: BorderRadius.circular(
                                                                                            5,
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      child: CustomText(
                                                                                        text:
                                                                                            'Pay ₹${paymentData.amount?.split('.')[0] ?? '0'}',
                                                                                        color:
                                                                                            Colors.white,
                                                                                        fontSize:
                                                                                            12,
                                                                                        fontWeight:
                                                                                            FontWeight.w500,
                                                                                      ),
                                                                                    );
                                                                                  }
                                                                                  return SizedBox.shrink();
                                                                                },
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ],
                                                                      ),
                                                                    ),

                                                                    const SizedBox(
                                                                      width: 10,
                                                                    ),

                                                                    // Right side selection indicator
                                                                    isSelected
                                                                        ? Icon(
                                                                          Icons
                                                                              .check_circle,
                                                                          color:
                                                                              ColorsRes.walletBalGreen,
                                                                          size:
                                                                              24,
                                                                        )
                                                                        : Container(
                                                                          height:
                                                                              20,
                                                                          width:
                                                                              20,
                                                                          decoration: BoxDecoration(
                                                                            shape:
                                                                                BoxShape.circle,
                                                                            border: Border.all(
                                                                              color:
                                                                                  Colors.grey,
                                                                              width:
                                                                                  1.5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                  ],
                                                                ),
                                                              );
                                                            },
                                                            separatorBuilder: (
                                                              BuildContext
                                                              context,
                                                              int index,
                                                            ) {
                                                              return Column(
                                                                children: [
                                                                  SizedBox(
                                                                    height: 5,
                                                                  ),
                                                                  Divider(),
                                                                ],
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),

                                                      // StatefulBuilder(
                                                      //   builder: (
                                                      //     BuildContext context,
                                                      //     StateSetter
                                                      //     setStateDialog,
                                                      //   ) {
                                                      //     return Card(
                                                      //       child: ListView.builder(
                                                      //         itemCount:
                                                      //             paymentOptions
                                                      //                 ?.length ??
                                                      //             0,
                                                      //         physics:
                                                      //             NeverScrollableScrollPhysics(),
                                                      //         shrinkWrap: true,
                                                      //         itemBuilder: (
                                                      //           context,
                                                      //           index,
                                                      //         ) {
                                                      //           if (paymentOptions ==
                                                      //                   null ||
                                                      //               paymentOptions
                                                      //                   .isEmpty) {
                                                      //             return const SizedBox.shrink();
                                                      //           }
                                                      //
                                                      //           final paymentData =
                                                      //               paymentOptions[index];
                                                      //
                                                      //           paymentId =
                                                      //               int.tryParse(
                                                      //                 paymentData
                                                      //                         .id ??
                                                      //                     '',
                                                      //               ) ??
                                                      //               0;
                                                      //           return Column(
                                                      //             crossAxisAlignment: CrossAxisAlignment.start,
                                                      //             children: [
                                                      //               RadioListTile(
                                                      //                 visualDensity:
                                                      //                     VisualDensity
                                                      //                         .compact,
                                                      //                 dense: true,
                                                      //                 contentPadding:
                                                      //                     EdgeInsets
                                                      //                         .zero,
                                                      //                 value:
                                                      //                     paymentId,
                                                      //                 groupValue:
                                                      //                     _selectedPayment,
                                                      //                 activeColor:
                                                      //                     ColorsRes
                                                      //                         .appColor,
                                                      //
                                                      //                 onChanged: (
                                                      //                   val,
                                                      //                 ) {
                                                      //                   final paymentData =
                                                      //                       paymentOptions[index];
                                                      //                   setStateDialog(() {
                                                      //                     _selectedPayment =
                                                      //                         val as int;
                                                      //                   });
                                                      //                   setState(() {
                                                      //                     _selectedPayment =
                                                      //                         val as int;
                                                      //                     if (paymentData
                                                      //                             .type ==
                                                      //                         "part") {
                                                      //                       selectedPaymentText =
                                                      //                           'Pay Part Payment';
                                                      //                     } else if (paymentData
                                                      //                             .type ==
                                                      //                         "driver") {
                                                      //                       selectedPaymentText =
                                                      //                           'Pay To Driver';
                                                      //                     } else {
                                                      //                       selectedPaymentText =
                                                      //                           'Pay Full Payment';
                                                      //                     }
                                                      //
                                                      //                     selectedPaymentOption =
                                                      //                         paymentData
                                                      //                             .type;
                                                      //                     selectedPaymentId =
                                                      //                         paymentData
                                                      //                             .id;
                                                      //                   });
                                                      //
                                                      //                   print(
                                                      //                     'select payment option and id is $selectedPaymentOption ---> $selectedPaymentId',
                                                      //                   );
                                                      //
                                                      //                   // 👇 First update the base payable amount
                                                      //                   cubit.updatePayableAmount(
                                                      //                     paymentData
                                                      //                             .amount ??
                                                      //                         '0.00',
                                                      //                   );
                                                      //
                                                      //                   // 👇 Then re-apply coupon discount if coupon is applied
                                                      //                   final couponAmount =
                                                      //                       context
                                                      //                           .read<
                                                      //                             CouponsCubit
                                                      //                           >()
                                                      //                           .selectedCouponAmount;
                                                      //                   if (couponAmount !=
                                                      //                           null &&
                                                      //                       couponAmount
                                                      //                           .isNotEmpty &&
                                                      //                       couponAmount !=
                                                      //                           '0.0') {
                                                      //                     cubit.applyCouponDiscount(
                                                      //                       couponAmount,
                                                      //                     );
                                                      //                     print(
                                                      //                       '✅ Re-applied coupon after payment change: ₹$couponAmount',
                                                      //                     );
                                                      //                   }
                                                      //                 },
                                                      //                 title: CustomText(
                                                      //                   text:
                                                      //                       paymentData
                                                      //                           .title ??
                                                      //                       "Make Part Payment Now",
                                                      //                   fontWeight:
                                                      //                       FontWeight
                                                      //                           .w500,
                                                      //                   fontSize: 12,
                                                      //                   color:
                                                      //                       _selectedPayment ==
                                                      //                               paymentId
                                                      //                           ? Colors
                                                      //                               .black
                                                      //                           : Colors
                                                      //                               .grey,
                                                      //                 ),
                                                      //                 subtitle: CustomText(
                                                      //                   text:
                                                      //                       "₹${paymentData.amount?.split('.')[0] ?? '0.00'}",
                                                      //                   fontSize: 10,
                                                      //                   fontWeight:
                                                      //                       FontWeight
                                                      //                           .w400,
                                                      //                   color:
                                                      //                       _selectedPayment ==
                                                      //                               paymentId
                                                      //                           ? Colors
                                                      //                               .black87
                                                      //                           : Colors
                                                      //                               .grey,
                                                      //                 ),
                                                      //               ),
                                                      //               if (_selectedPayment == paymentId)
                                                      //                 SizedBox(
                                                      //
                                                      //                   child: BlocBuilder<
                                                      //                       WalletBalCubit,
                                                      //                       WalletBalanceState
                                                      //                   >(
                                                      //                     builder: (context, state) {
                                                      //                       if (state is WalletBalanceLoadedState) {
                                                      //                         final walletData = state.walletBalanceModel;
                                                      //                         final walletBalance = walletData.data;
                                                      //                         final String balanceStr = walletBalance
                                                      //                             .toString()
                                                      //                             .replaceAll(RegExp(r'[^\d.]'), '');
                                                      //                         final double balance =
                                                      //                             double.tryParse(balanceStr) ?? 0.0;
                                                      //
                                                      //                         // Clean and parse payable safely
                                                      //                         final String payableStr = cubit.payableAmount
                                                      //                             .toString()
                                                      //                             .replaceAll(RegExp(r'[^\d.]'), '');
                                                      //                         final double payableValue =
                                                      //                             double.tryParse(payableStr) ?? 0.0;
                                                      //                         final double couponValue =
                                                      //                             double.tryParse(
                                                      //                               selectedCoupon
                                                      //                                   .selectedCouponData
                                                      //                                   ?.amount ??
                                                      //                                   '0.0',
                                                      //                             ) ??
                                                      //                                 0.0;
                                                      //
                                                      //                         final double payable =
                                                      //                             payableValue - couponValue;
                                                      //
                                                      //                         print(
                                                      //                           'Payable: $payable, Wallet Balance: $balance',
                                                      //                         );
                                                      //                         return ElevatedButton(
                                                      //                           onPressed: () async {
                                                      //                             final vendorData =
                                                      //                             SharePreference.getSelectedVendorData();
                                                      //                             final bookingId =
                                                      //                                 vendorData?["booking_id"] ?? 'N/A';
                                                      //                             print(
                                                      //                               'booking id is at booking detail screen $bookingId',
                                                      //                             );
                                                      //                             final betId =
                                                      //                                 vendorData?["bet_id"] ?? 'N/A';
                                                      //                             final fareId =
                                                      //                                 vendorData?["fare_id"] ?? 'N/A';
                                                      //                             final baseFare =
                                                      //                                 vendorData?["base_fare"] ?? 'N/A';
                                                      //                             final gstAmt =
                                                      //                                 vendorData?["gst_amount"] ?? 'N/A';
                                                      //                             final totalFare =
                                                      //                                 vendorData?["amount"] ?? 'N/A';
                                                      //                             selectedCoupon.selectedCouponData;
                                                      //                             print(
                                                      //                               'selectedPayment value is $_selectedPayment',
                                                      //                             );
                                                      //                             if (payable > balance &&
                                                      //                                 _selectedPayment != 2) {
                                                      //                               final double difference =
                                                      //                                   balance - payable;
                                                      //                               print("Amount to Pay: ₹$difference");
                                                      //                               final double amount = difference.abs();
                                                      //                               print('difference amount $amount');
                                                      //                               context.push(
                                                      //                                 RoutesConstant.MY_WALLET,
                                                      //                                 extra: {
                                                      //                                   "customerId":
                                                      //                                   GlobalUser.userData?.id ??
                                                      //                                       "N/A",
                                                      //                                   "rechargeAmount": amount.toString(),
                                                      //                                   "bookingId": bookingId,
                                                      //                                   "betId": betId,
                                                      //                                   "couponIds":
                                                      //                                   context
                                                      //                                       .read<CouponsCubit>()
                                                      //                                       .selectedCouponIds ??
                                                      //                                       'N/A',
                                                      //                                   "baseFare": baseFare,
                                                      //                                   "gstAmt": gstAmt,
                                                      //                                   "totalFare": totalFare,
                                                      //                                   "paymentOptions":
                                                      //                                   selectedPaymentOption,
                                                      //                                   "paymentOptionId":
                                                      //                                   selectedPaymentId,
                                                      //                                   "payableAmount":
                                                      //                                   cubit.payableAmount,
                                                      //                                 },
                                                      //                               );
                                                      //                             } else if (_selectedPayment == 2) {
                                                      //                               final response = await context
                                                      //                                   .read<ConfirmBookingCubit>()
                                                      //                                   .getConfirmBooking(
                                                      //                                 GlobalUser.userData?.id ?? "",
                                                      //                                 "",
                                                      //                                 bookingId,
                                                      //                                 betId,
                                                      //                                 context
                                                      //                                     .read<CouponsCubit>()
                                                      //                                     .selectedCouponIds ??
                                                      //                                     '',
                                                      //
                                                      //                                 baseFare,
                                                      //                                 gstAmt,
                                                      //                                 totalFare,
                                                      //                                 selectedPaymentOption ?? "",
                                                      //                                 selectedPaymentId ?? "",
                                                      //                                 cubit.payableAmount,
                                                      //                                 context,
                                                      //                               );
                                                      //                               final result = response.toJson();
                                                      //                               print(
                                                      //                                 "✅ Full booking response when option is driver: ${response.toJson()}",
                                                      //                               );
                                                      //                             } else {
                                                      //                               context.push(
                                                      //                                 RoutesConstant.REVIEW_PAY_SCREEN,
                                                      //                                 extra: {
                                                      //                                   'bookingId': bookingId,
                                                      //                                   'paymentOptionType':
                                                      //                                   selectedPaymentOption,
                                                      //                                   'paymentOptionId':
                                                      //                                   selectedPaymentId,
                                                      //                                 },
                                                      //                               );
                                                      //                             }
                                                      //                           },
                                                      //                           style: ElevatedButton.styleFrom(
                                                      //                             backgroundColor: ColorsRes.walletBalGreen,
                                                      //                             // Button color
                                                      //                             foregroundColor: Colors.white,
                                                      //                             // Text color
                                                      //                             padding: const EdgeInsets.symmetric(
                                                      //                               horizontal: 15,
                                                      //                               vertical: 0,
                                                      //                             ),
                                                      //                             shape: RoundedRectangleBorder(
                                                      //                               borderRadius: BorderRadius.circular(
                                                      //                                 5,
                                                      //                               ), // Rounded corners
                                                      //                             ),
                                                      //                             elevation: 2, // Shadow
                                                      //                           ),
                                                      //                           child:
                                                      //                           context
                                                      //                               .read<ConfirmBookingCubit>()
                                                      //                               .isLoading
                                                      //                               ? SizedBox(
                                                      //                             height: 20,
                                                      //                             width: 20,
                                                      //                             child: CircularProgressIndicator(
                                                      //                               color: Colors.white,
                                                      //                               strokeWidth: 3,
                                                      //                             ),
                                                      //                           )
                                                      //                               : CustomText(
                                                      //                             text:
                                                      //                             'Pay ₹${cubit.payableAmount.split('.')[0]}',
                                                      //                             color: Colors.white,
                                                      //                             fontSize: 14,
                                                      //                             fontWeight: FontWeight.w500,
                                                      //                           ),
                                                      //                         );
                                                      //                       }
                                                      //                       return SizedBox.shrink();
                                                      //                     },
                                                      //                   ),
                                                      //                 ),
                                                      //             ],
                                                      //           );
                                                      //         },
                                                      //       ),
                                                      //     );
                                                      //   },
                                                      // ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                      );
                                    },
                                    child: CustomText(
                                      text: 'PAY MODE',
                                      fontSize: 12,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 2),
                                  payModeOpen
                                      ? Icon(
                                        Icons.keyboard_arrow_up,
                                        size: 16,
                                        color: Colors.grey,
                                      )
                                      : Icon(
                                        Icons.keyboard_arrow_down,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                ],
                              ),
                              SizedBox(height: 5),

                              CustomText(
                                text: 'Pay Via Gateway',
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                              SizedBox(height: 5),
                              CustomText(
                                text: selectedPaymentText,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey,
                              ),
                            ],
                          ),

                          SizedBox(
                            width: 180,
                            child: BlocBuilder<
                              WalletBalCubit,
                              WalletBalanceState
                            >(
                              builder: (context, state) {
                                if (state is WalletBalanceLoadedState) {
                                  final walletData = state.walletBalanceModel;
                                  final walletBalance = walletData.data;
                                  final String balanceStr = walletBalance
                                      .toString()
                                      .replaceAll(RegExp(r'[^\d.]'), '');
                                  final double balance =
                                      double.tryParse(balanceStr) ?? 0.0;

                                  // Clean and parse payable safely
                                  final String payableStr = cubit.payableAmount
                                      .toString()
                                      .replaceAll(RegExp(r'[^\d.]'), '');
                                  final double payableValue =
                                      double.tryParse(payableStr) ?? 0.0;
                                  final double couponValue =
                                      double.tryParse(
                                        selectedCoupon
                                                .selectedCouponData
                                                ?.amount ??
                                            '0.0',
                                      ) ??
                                      0.0;

                                  final double payable =
                                      payableValue - couponValue;

                                  print(
                                    'Payable: $payable, Wallet Balance: $balance',
                                  );
                                  return ElevatedButton(
                                    onPressed: () async {
                                      final vendorData =
                                          SharePreference.getSelectedVendorData();
                                      final bookingId =
                                          vendorData?["booking_id"] ?? 'N/A';
                                      print(
                                        'booking id is at booking detail screen $bookingId',
                                      );
                                      final betId =
                                          vendorData?["bet_id"] ?? 'N/A';
                                      final fareId =
                                          vendorData?["fare_id"] ?? 'N/A';
                                      final baseFare =
                                          vendorData?["base_fare"] ?? 'N/A';
                                      final gstAmt =
                                          vendorData?["gst_amount"] ?? 'N/A';
                                      final totalFare =
                                          vendorData?["amount"] ?? 'N/A';
                                      selectedCoupon.selectedCouponData;
                                      print(
                                        'selectedPayment value is $_selectedPayment',
                                      );
                                      if (payable > balance &&
                                          _selectedPayment != 2) {
                                        final double difference =
                                            balance - payable;
                                        print("Amount to Pay: ₹$difference");
                                        final double amount = difference.abs();
                                        print('difference amount $amount');
                                        context.push(
                                          RoutesConstant.MY_WALLET,
                                          extra: {
                                            "customerId":
                                                GlobalUser.userData?.id ??
                                                "N/A",
                                            "rechargeAmount": amount.toString(),
                                            "bookingId": bookingId,
                                            "betId": betId,
                                            "couponIds":
                                                context
                                                    .read<CouponsCubit>()
                                                    .selectedCouponIds ??
                                                'N/A',
                                            "baseFare": baseFare,
                                            "gstAmt": gstAmt,
                                            "totalFare": totalFare,
                                            "paymentOptions":
                                                selectedPaymentOption,
                                            "paymentOptionId":
                                                selectedPaymentId,
                                            "payableAmount":
                                                cubit.payableAmount,
                                          },
                                        );
                                      } else if (_selectedPayment == 2) {
                                        final response = await context
                                            .read<ConfirmBookingCubit>()
                                            .getConfirmBooking(
                                              GlobalUser.userData?.id ?? "",
                                              "",
                                              bookingId,
                                              betId,
                                              context
                                                      .read<CouponsCubit>()
                                                      .selectedCouponIds ??
                                                  '',

                                              baseFare,
                                              gstAmt,
                                              totalFare,
                                              selectedPaymentOption ?? "",
                                              selectedPaymentId ?? "",
                                              cubit.payableAmount,
                                              context,
                                            );
                                        final result = response.toJson();
                                        print(
                                          "✅ Full booking response when option is driver: ${response.toJson()}",
                                        );
                                      } else {
                                        context.push(
                                          RoutesConstant.REVIEW_PAY_SCREEN,
                                          extra: {
                                            'bookingId': bookingId,
                                            'paymentOptionType':
                                                selectedPaymentOption,
                                            'paymentOptionId':
                                                selectedPaymentId,
                                          },
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ColorsRes.walletBalGreen,
                                      // Button color
                                      foregroundColor: Colors.white,
                                      // Text color
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 15,
                                        vertical: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          10,
                                        ), // Rounded corners
                                      ),
                                      elevation: 4, // Shadow
                                    ),
                                    child:
                                        context
                                                .read<ConfirmBookingCubit>()
                                                .isLoading
                                            ? SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 3,
                                              ),
                                            )
                                            : CustomText(
                                              text:
                                                  'Pay ₹${cubit.payableAmount.split('.')[0]}',
                                              color: Colors.white,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                  );
                                }
                                return SizedBox.shrink();
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      // isCouponApplied
                      // ? Row(
                      // mainAxisAlignment: MainAxisAlignment.start,
                      // children: [
                      // Column(
                      // mainAxisAlignment: MainAxisAlignment.start,
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      // children: [
                      // Row(
                      // children: [
                      // CustomText(
                      // text: "Coupon Discount: ",
                      // fontSize: 12,
                      // fontWeight: FontWeight.w500,
                      // color: Colors.grey.shade400,
                      // ),
                      // CustomText(
                      // text: "- ₹${context.read<CouponsCubit>().selectedCouponAmount}",
                      // fontSize: 12,
                      // fontWeight: FontWeight.w500,
                      // color: Colors.grey.shade400,
                      //
                      // ),
                      //
                      // ],
                      // ),
                      //
                      //
                      // ],
                      // ),
                      // ],
                      // )
                      //     : SizedBox.shrink(),
                      //
                      // const SizedBox(height: 20),

                      // Pay button
                      // SafeArea(
                      // child: BlocBuilder<WalletBalCubit, WalletBalanceState>(
                      // builder: (context, state) {
                      // // final selectedCoupons = context.read<CouponsCubit>().selectedCouponData;
                      // if (state is WalletBalanceLoadedState) {
                      // final walletData = state.walletBalanceModel;
                      // final walletBalance = walletData.data;
                      // final String balanceStr = walletBalance
                      //     .toString()
                      //     .replaceAll(RegExp(r'[^\d.]'), '');
                      // final double balance =
                      // double.tryParse(balanceStr) ?? 0.0;
                      //
                      // // Clean and parse payable safely
                      // final String payableStr = cubit.payableAmount
                      //     .toString()
                      //     .replaceAll(RegExp(r'[^\d.]'), '');
                      // final double payableValue =
                      // double.tryParse(payableStr) ?? 0.0;
                      // final double couponValue =
                      // double.tryParse(
                      // selectedCoupon.selectedCouponData?.amount ??
                      // '0.0',
                      // ) ??
                      // 0.0;
                      //
                      // final double payable = payableValue - couponValue;
                      //
                      // print(
                      // 'Payable: $payable, Wallet Balance: $balance',
                      // );
                      // return CustomButtonWidget(
                      // color: ColorsRes.buttonColor,
                      // onTap: () async {
                      // final vendorData =
                      // SharePreference.getSelectedVendorData();
                      // final bookingId =
                      // vendorData?["booking_id"] ?? 'N/A';
                      // print('booking id is at booking detail screen $bookingId');
                      // final betId = vendorData?["bet_id"] ?? 'N/A';
                      // final fareId =
                      // vendorData?["fare_id"] ?? 'N/A';
                      // final baseFare =
                      // vendorData?["base_fare"] ?? 'N/A';
                      // final gstAmt =
                      // vendorData?["gst_amount"] ?? 'N/A';
                      // final totalFare =
                      // vendorData?["amount"] ?? 'N/A';
                      // selectedCoupon.selectedCouponData;
                      // print(
                      // 'selectedPayment value is $_selectedPayment',
                      // );
                      // if (payable > balance &&
                      // _selectedPayment != 2) {
                      // final double difference = balance - payable;
                      // print("Amount to Pay: ₹$difference");
                      // final double amount = difference.abs();
                      // print('difference amount $amount');
                      // context.push(
                      // RoutesConstant.MY_WALLET,
                      // extra: {
                      // "customerId": GlobalUser.userData?.id ?? "N/A",
                      // "rechargeAmount": amount.toString(),
                      // "bookingId": bookingId,
                      // "betId": betId,
                      // "couponIds": context.read<CouponsCubit>().selectedCouponIds ?? 'N/A',
                      // "baseFare": baseFare,
                      // "gstAmt": gstAmt,
                      // "totalFare": totalFare,
                      // "paymentOptions": selectedPaymentOption,
                      // "paymentOptionId": selectedPaymentId,
                      // "payableAmount": cubit.payableAmount,
                      // }
                      // );
                      // } else if (_selectedPayment == 2) {
                      //
                      // final response = await context
                      //     .read<ConfirmBookingCubit>()
                      //     .getConfirmBooking(
                      //
                      // GlobalUser.userData?.id ?? "",
                      // "",
                      // bookingId,
                      // betId,
                      // context.read<CouponsCubit>().selectedCouponIds??'',
                      //
                      // baseFare,
                      // gstAmt,
                      // totalFare,
                      // selectedPaymentOption ?? "",
                      // selectedPaymentId ?? "",
                      // cubit.payableAmount,context
                      // );
                      // final result = response.toJson();
                      // print(
                      // "✅ Full booking response when option is driver: ${response.toJson()}",
                      // );
                      //
                      // } else {
                      // context.push(
                      // RoutesConstant.REVIEW_PAY_SCREEN,
                      // extra: {
                      // 'bookingId': bookingId,
                      // 'paymentOptionType':
                      // selectedPaymentOption,
                      // 'paymentOptionId': selectedPaymentId,
                      // },
                      // );
                      // }
                      // },
                      // child:
                      // context
                      //     .read<ConfirmBookingCubit>()
                      //     .isLoading
                      // ? SizedBox(
                      // height: 20,
                      // width: 20,
                      // child: CircularProgressIndicator(
                      // color: Colors.white,
                      // strokeWidth: 3,
                      // ),
                      // )
                      //     : CustomText(
                      // text: 'Proceed to pay',
                      // fontWeight: FontWeight.w500,
                      // fontSize: 14,
                      // ),
                      // );
                      // }
                      // return CustomButtonWidget(
                      // color: ColorsRes.buttonColor,
                      // onTap: () {},
                      // child: context
                      //     .read<ConfirmBookingCubit>()
                      //     .isLoading
                      // ? SizedBox(
                      // height: 20,
                      // width: 20,
                      // child: CircularProgressIndicator(
                      // color: Colors.white,
                      // strokeWidth: 3,
                      // ),
                      // )
                      //     : CustomText(
                      // text: 'Proceed to pay',
                      // fontWeight: FontWeight.w500,
                      // fontSize: 14,
                      // ),
                      // );
                      // },
                      // ),
                      // ),
                    ],
                  );
                }
                return SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }

  // ------- Reusable Widgets ----------
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: BoxShadows.defaultShadow,
      ),
      child: child,
    );
  }

  Widget _cityRow({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: title,
              color: ColorsRes.grey,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            CustomText(
              text: subtitle,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ],
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Divider(endIndent: 8, thickness: 1)),
          CustomText(text: title, fontWeight: FontWeight.w600, fontSize: 20),
          Expanded(child: Divider(indent: 8, thickness: 1)),
        ],
      ),
    );
  }

  Widget _couponTile({
    required String title,
    required String desc,
    required String code,
    required String discount,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Container(
            width: 110,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
            ),
            child: RotatedBox(
              quarterTurns: -1,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    discount,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(desc),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          code,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Apply Coupons"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
