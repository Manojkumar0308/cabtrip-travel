
import 'package:customer/core/const/images/app_images.dart';
import 'package:customer/core/general_widgets/common_utils.dart';
import 'package:customer/core/routes/routes_constant.dart';
import 'package:customer/payment_token/bloc/cubit/payment_token_cubit.dart';
import 'package:customer/view/home/widgets/top_up_amount.dart';
import 'package:customer/view/wallet/cubit/verify_payment_cubit.dart';
import 'package:customer/view/wallet/cubit/verify_payment_states.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_cubit.dart';
import 'package:customer/view/wallet/cubit/wallet_bal_state.dart';
import 'package:customer/view/wallet/cubit/wallet_history_state.dart';
import 'package:customer/view/wallet_transactions/wallet_transaction_list.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/const/svg/AppSVG.dart';
import '../../core/styles/colorsRes.dart';
import '../../logic/base_state.dart';
import '../../provider/data/global_data/global_user_data.dart';
import '../../utils/headings.dart';

import '../bookings/booking/bloc/confirmBooking_cubit.dart';
import '../bookings/booking_success_dilogue.dart';
import '../bottom_nav/widgets/my_customapp_bar.dart';
import '../coupons/bloc/cubit/coupons_cubit.dart';
import '../home/widgets/common_container..dart';
import '../home/widgets/custom_container_btn.dart';
import '../home/widgets/failure_common_dialog.dart';
import '../home/widgets/success_dialog.dart';
import 'cubit/cubit_class.dart';
import 'cubit/cubit_states.dart';
import 'cubit/wallet_historycubit_class.dart';

class MyWallet extends StatefulWidget {
  const MyWallet( {super.key, required this.showAppbar, this.customerId, this.bookingId, this.betId, this.couponIds, this.baseFare, this.gstAmt, this.totalFare, this.paymentOptions, this.paymentOptionId, this.payableAmount, this.rechargeAmount, });

  final bool showAppbar;
  final String? rechargeAmount;
  final String? customerId;
  final String? bookingId;
  final String? betId;
  final String? couponIds;
  final String? baseFare;
  final String? gstAmt;
  final String? totalFare;
  final String? paymentOptions;
  final String? paymentOptionId;
  final String? payableAmount;

  @override
  State<MyWallet> createState() => _MyWalletState();
}

class _MyWalletState extends State<MyWallet> {
  TextEditingController walletController = TextEditingController();
  bool isSuccess = true;
  int? selectedIndex;
  bool _isLoading = false;
  late Razorpay _razorpay;
  String fromDate = 'N/A';
  String toDate = 'N/A';
  int razorpayAmt = 0;
String? confirmBookingId;
String? confirmBookingVendor;
String? confirmBookingDate;
bool success = false;
  @override
  void initState() {

    print("Recharge Amount: ${widget.rechargeAmount}");
    context.read<WalletBalCubit>().getWalletBal(GlobalUser.userData?.id ?? 'N/A');
    initMethod();
    setState(() {

      selectedIndex = null;
    });
    super.initState();
  }

  Future<void> initMethod() async {
    if(widget.rechargeAmount==null){
      walletController.text = '0';
    }else{
      walletController.text = widget.rechargeAmount.toString().split('.')[0];
    }

    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentErrorResponse);
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccessResponse);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWalletSelected);
    context.read<WalletBalCubit>().getWalletBal(GlobalUser.userData?.id ?? 'N/A');
    context.read<AmountCubit>().getAmounts();
    final fDate =
        context
            .read<WalletHistoryCubit>()
            .getFromDateOneMonthAgo();
    final tDate = context.read<WalletHistoryCubit>().getToDate();
    if (!mounted) return;
    context.read<WalletHistoryCubit>().fetchWalletHistory(
      GlobalUser.userData?.id ?? 'N/A',
      fDate,
      tDate,


    );

    if (!mounted) return;
setState(() {
  selectedIndex = null;
  // walletController.text = '0';
});
  }

  Future<void> startPayment(Map<String, dynamic> map) async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        _razorpay.open(map);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    });
  }

  void handlePaymentErrorResponse(PaymentFailureResponse response) {
    /*
    * PaymentFailureResponse contains three values:
    * 1. Error Code
    * 2. Error Description
    * 3. Metadata
    * */
    final paymentTokenCubit = context.read<PaymentTokenCubit>();
    final payload = context.read<VerifyPaymentCubit>().paymentPayload(
      paymentTokenCubit.razorPayKeyId ?? "N/A",
      paymentTokenCubit.razorPayOrderId ?? 'N/A',

      paymentTokenCubit.tableId ?? "N/A",
      "",
      GlobalUser.userData?.id ?? "N/A",
    );
    print('keyId of razor pay is : ${paymentTokenCubit.razorPayKeyId}');
    print('Order of razor pay is : ${paymentTokenCubit.razorPayOrderId}');

    print('tableID is ${paymentTokenCubit.tableId}');
    print('payload of verify payment api -->$payload');
    // context.read<VerifyPaymentCubit>().getVerifyPayment(payload);
    showDialog(
      context: context,
      builder:
          (_) => FailureCommonDialog(
        title: 'Top Up Failed!',
        imageUrl: 'assets/images/failure_dialog_wallet.png',
        tryText:
        'Your Topup transaction failed Would you like to retry?',
        btntxt: 'Exit',
      ),
    );

  }

  void handlePaymentSuccessResponse(PaymentSuccessResponse response) {
    /*
    * Payment Success Response contains three values:
    * 1. Order ID
    * 2. Payment ID
    * 3. Signature
    * */


    final paymentTokenCubit = context.read<PaymentTokenCubit>();
    final payload = context.read<VerifyPaymentCubit>().paymentPayload(
      paymentTokenCubit.razorPayKeyId ?? "N/A",
      paymentTokenCubit.razorPayOrderId ?? 'N/A',

      paymentTokenCubit.tableId ?? "N/A",
      "",
      GlobalUser.userData?.id ?? "N/A",
    );
    print('keyId of razor pay is : ${paymentTokenCubit.razorPayKeyId}');
    print('Order of razor pay is : ${paymentTokenCubit.razorPayOrderId}');
    print('signature of success payment ${response.signature}');
    print('tableID is ${paymentTokenCubit.tableId}');
    print('payload of verify payment api -->$payload');
    context.read<VerifyPaymentCubit>().getVerifyPayment(payload).then((value) {
      context.read<WalletBalCubit>().getWalletBal(
        GlobalUser.userData?.id ?? 'N/A',
      );
      context.read<WalletHistoryCubit>().fetchWalletHistory(
        GlobalUser.userData?.id ?? 'N/A',
        context.read<WalletHistoryCubit>().getFromDateOneMonthAgo(), //fDate
        context.read<WalletHistoryCubit>().getToDate(), //tDate

      );
    });

  }

  void handleExternalWalletSelected(ExternalWalletResponse response) {
    final paymentTokenCubit = context.read<PaymentTokenCubit>();
    final payload = context.read<VerifyPaymentCubit>().paymentPayload(
      paymentTokenCubit.razorPayKeyId ?? "N/A",
      paymentTokenCubit.razorPayOrderId ?? 'N/A',

      paymentTokenCubit.tableId ?? "N/A",
      "",
      GlobalUser.userData?.id ?? "N/A",
    );
    print('keyId of razor pay is : ${paymentTokenCubit.razorPayKeyId}');
    print('Order of razor pay is : ${paymentTokenCubit.razorPayOrderId}');

    print('tableID is ${paymentTokenCubit.tableId}');
    print('payload of verify payment api -->$payload');
    context.read<VerifyPaymentCubit>().getVerifyPayment(payload).then((value) {
      context.read<WalletBalCubit>().getWalletBal(
        GlobalUser.userData?.id ?? 'N/A',
      );

      context.read<WalletHistoryCubit>().fetchWalletHistory(
        GlobalUser.userData?.id ?? 'N/A',
        context.read<WalletHistoryCubit>().getFromDateOneMonthAgo(), //fDate
        context.read<WalletHistoryCubit>().getToDate(), //tDate

      );
    });
    showTopSnackBar(
      context: context,
      message: "💳  External Wallet Selected: ${response.walletName}",
      backgroundColor: Colors.white,
    );
  }

  Future<void> walletRechargeBooking() async {
    try {
      final confirmBookingCubit = context.read<ConfirmBookingCubit>();
      final response = await confirmBookingCubit.getConfirmBooking(
        GlobalUser.userData?.id ?? "N/A",
        "yes",
        widget.bookingId ?? "N/A",
        widget.betId ?? "N/A",
        context.read<CouponsCubit>().selectedCouponIds ?? 'N/A',
        widget.baseFare ?? 'N/A',
        widget.gstAmt ?? 'N/A',
        widget.totalFare ?? 'N/A',
        widget.paymentOptions ?? 'N/A',
        widget.paymentOptionId ?? 'N/A',
        widget.payableAmount ?? 'N/A',context
      );

      if (response['status'] == true) {

          confirmBookingId = response['data']['booking_id'] ?? 'N/A';
          confirmBookingDate = response['data']['date'] ?? 'N/A';
          confirmBookingVendor = response['data']['vendor_name'] ?? 'N/A';


        // ✅ Update wallet after booking confirm

setState(() {
  success = true;
});
        // ✅ Now show Booking Success Dialog

      } else {

      }
    } catch (e) {

    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    walletController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return RefreshIndicator(
      backgroundColor: ColorsRes.buttonColor,
      color: Colors.white,
      onRefresh: () => initMethod(),
      child: Scaffold(
        appBar:
            widget.showAppbar == true
                ? MyCustomAppbar(

                  screenName: 'My Wallet',actions: [
              Padding(
                padding: const EdgeInsets.only(top: 4.0, right: 8),
                child: InkWell(
                  onTap: ()async {
                    context.push(RoutesConstant.TRANSACTION_HISTORY);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min, // prevent Row from expanding
                    children: [
                      SvgPicture.asset(
                        AppSVG.amountWallet,
                        height: 20,
                        width: 20,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 5),
                      ValueListenableBuilder<String>(
                        valueListenable: context.read<WalletBalCubit>().walletBalanceNotifier,
                        builder: (context, balance, _) {
                          final displayBal = balance.split('.')[0];
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: Text(
                              '₹ $displayBal',
                              key: ValueKey(balance),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          );
                        },
                      )


                    ],
                  ),
                ),
              ),
            ], centerTitle: false,


                )
                : null,
        body: BlocListener<VerifyPaymentCubit, VerifyPaymentState>(
          listener: (context, state) {
            if (state is VerifyPaymentLoadedState) {
              final paymentStatus = state.verifyPaymentModel;

              if (paymentStatus.status == true) {
                print('Payment got success');
                DateTime dateTime = DateTime.parse(paymentStatus.date.toString());

                // Format the DateTime object to desired format
                String formatted = DateFormat("d MMM, yyyy, hh:mm a").format(dateTime);
                if(widget.rechargeAmount==null){
                  success = false;
                  showDialog(
                    context: context,
                    builder:
                        (_) => CommonSuccessDialog(
                      imageUrl: AppImages.successWallet,
                      title: 'Top Up Successful!',
                      text4: 'Exit',
                      rowTxt1: paymentStatus.transactionId,
                      rowTxt2: formatted ,
                      rowTxt3: '₹${walletController.text}',
                      isBooking: widget.rechargeAmount==null ?false:true,
                    ),
                  );
                }else{

                    walletRechargeBooking().then((value){
                      context.read<WalletBalCubit>().getWalletBal(GlobalUser.userData?.id ?? 'N/A');


                    });



                }

              } else if (paymentStatus.status == false) {
                print('Payment got failed');

                showDialog(
                  context: context,
                  builder:
                      (_) => FailureCommonDialog(
                        title: 'Top Up Failed!',
                        imageUrl: 'assets/images/failure_dialog_wallet.png',
                        tryText:
                            'Your TopUp transaction failed Would you like to retry?',
                        btntxt: 'Retry',
                      ),
                );
              } else {}
            } if(state is VerifyPaymentErrorState){
                 showDialog(
                context: context,
                builder:
                    (_) => FailureCommonDialog(
                  title: 'Top Up Failed!',
                  imageUrl: 'assets/images/failure_dialog_wallet.png',
                  tryText:
                  state.message,
                  btntxt: 'Exit',
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child:
            SingleChildScrollView(
              child: Column(

                children: [
                  Center(
                    child: CustomText(
                      text: 'Enter The Amount To Top Up',
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 15),
                  BlocBuilder<AmountCubit, AmountState>(
                    builder: (context, state) {
                      final wallet = context.read<AmountCubit>();
                      if (walletController.text.isEmpty || walletController.text == '0') {
                        if (widget.rechargeAmount != null) {
                          walletController.text = double.parse(widget.rechargeAmount!).toStringAsFixed(0);
                        } else if (selectedIndex != null) {
                          walletController.text = wallet.amounts[selectedIndex!].amount.split('.')[0];
                        } else {
                        }
                      }


                      if (state is AmountLoading) {
                        return Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: CommonContainer(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 80.0,
                              ),
                              child: TextField(),
                            ),
                          ),
                        );
                      }
                      if (state is AmountLoaded) {
                        return
                          CommonContainer(
                            child: Center(
                              child: IntrinsicWidth(
                                child: TextField(
                                  maxLines: 1,
                                  controller: walletController,
                                  keyboardType: TextInputType.number,
                                  cursorColor: Colors.black,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.zero,


                                    border: const UnderlineInputBorder(borderSide: BorderSide.none),
                                    enabledBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: ColorsRes.borderTextEdit,
                                        width: 1,
                                      ),
                                    ),
                                    focusedBorder:  UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: ColorsRes.borderTextEdit,
                                        width: 1,
                                      ),
                                    ),
                                    prefixText: '₹ ',
                                    prefixStyle: const TextStyle(
                                      fontSize: 28,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  onTap: () {
                                    // Select all text when tapping, making it easy to replace '0'
                                    if (walletController.text == '0') {
                                      walletController.selection = TextSelection(
                                        baseOffset: 0,
                                        extentOffset: walletController.text.length,
                                      );
                                    }
                                  },

                                  style: const TextStyle(
                                    fontSize: 28,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          );

                      }
                      if (state is AmountError) {
                        return Center(
                          child: Text(
                            state.message,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      }
                      return CommonContainer(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 80.0),
                          child: TextField(
                            readOnly: true,
                            controller: walletController,
                            textAlign: TextAlign.center,
                            cursorColor: Colors.black,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.only(bottom: 10.0),
                              hintText: 'Your Amount',
                              hintStyle: TextStyle(
                                fontSize: 28,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                              border: UnderlineInputBorder(
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: ColorsRes.borderTextEdit,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: ColorsRes.borderTextEdit,
                                  width: 1,
                                ),
                              ),
                            ),

                            style: TextStyle(
                              fontSize: 28,
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 15),

                  BlocBuilder<AmountCubit, AmountState>(
                    builder: (context, state) {
                      final wallet = context.read<AmountCubit>();
                      if (state is AmountLoading) {
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: 4,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3, // 3 columns
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 2.5, // adjust as needed
                              ),
                          itemBuilder: (context, index) {
                            return Shimmer.fromColors(
                              baseColor: Colors.grey.shade300,
                              highlightColor: Colors.grey.shade100,
                              child: TopUpAmountContainer(
                                amount: '',
                                color: Colors.grey,
                              ),
                            );
                          },
                        );
                      }
                      if (state is AmountLoaded) {
                        final amounts = state.amounts;
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: amounts.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3, // 3 columns
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 2.5, // adjust as needed
                              ),
                          itemBuilder: (context, index) {
                            final plan = wallet.amounts[index].amount;


                            return InkWell(
                              onTap: () {

                                  setState(() {
                                    selectedIndex = index;
                                    final cleanAmount = plan.replaceAll('₹', '').split('.')[0].trim();
                                    wallet.selectedAmount = cleanAmount;
                                    walletController.text = cleanAmount;
                                  });

                              },
                              child: TopUpAmountContainer(
                                amount: '₹${plan.split('.')[0]}',
                                color:
                                    selectedIndex == index
                                        ? ColorsRes.buttonColor
                                        : ColorsRes.buttonColor.withOpacity(
                                          0.4,
                                        ),
                              ),
                            );
                          },
                        );
                      }
                      return Center(
                        child: CustomText(
                          text: 'No recharge plan available',
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 30),
                  BlocBuilder<AmountCubit, AmountState>(
                    builder: (context, state) {
                      if (state is AmountLoading) {
                        Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: CustomButtonContainer(
                            color: ColorsRes.buttonColor,
                            child:
                                _isLoading
                                    ? Center(
                                      child: SizedBox(
                                        height: 15,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                    : CustomText(
                                      text: 'Add Money',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                        );
                      }
                      if (state is AmountLoaded) {
                        return InkWell(
                          onTap: () async {
                            setState(() {
                              _isLoading = true;
                            });
if(walletController.text =='0'){
  Fluttertoast.showToast(
    msg: 'Please Enter the valid amount',
    backgroundColor: Colors.red,
    fontSize: 14,
    gravity: ToastGravity.CENTER,
  );
}
                            final amount =
                                walletController.text
                                    .replaceAll('₹', '')
                                    .trim();
                            if (amount.isEmpty || amount == '0') {
                              Fluttertoast.showToast(
                                msg: 'Please enter a valid amount',
                                backgroundColor: Colors.red,
                                fontSize: 14,
                                gravity: ToastGravity.CENTER,
                              );
                              setState(() {
                                _isLoading = false;
                              });
                              return; // 🔥 Stop here, don’t call API
                            } else {
                              razorpayAmt = int.parse(amount);
                            }

                            final customerId = GlobalUser.userData?.id ?? 'N/A';


                            print('razorpayamount -->$razorpayAmt');

                            final response = await context
                                .read<PaymentTokenCubit>()
                                .fetchPaymentToken(customerId, "", amount);
                            print('generate payment token  response $response');

                            if (response.status == true) {
                              final razorpayKeyId = response.keyId;
                              final razorpayOrderId = response.razorpayOrderId;
                              print("Razorpay Order ID: $razorpayKeyId");

                              var options = {
                                'key': razorpayKeyId,
                                'amount': razorpayAmt * 100,
                                'order_id': razorpayOrderId,

                                'description': 'Wallet Top-up',
                                'timeout': 120, // in seconds
                                // 'disable_redesign_v15': false,
                                'experiments.upi_turbo':true,
                                'prefill': {
                                  'contact':
                                      GlobalUser.userData?.mobile.toString(),
                                  'email':
                                      GlobalUser.userData?.emailId.toString(),
                                },
                              };

                              print('razorpay options are $options');
                              if (razorpayAmt != 0) {
                                setState(() {
                                  _isLoading = false;
                                });
                                await startPayment(options);
                              } else {
                                Fluttertoast.showToast(
                                  msg: 'Please Enter the valid amount',
                                  backgroundColor: Colors.red,
                                  fontSize: 12,
                                  gravity: ToastGravity.CENTER,
                                );
                              }
                            }
                          },
                          child: CustomButtonContainer(
                            color:
                                _isLoading
                                    ? ColorsRes.buttonColor.withOpacity(0.30)
                                    : ColorsRes.buttonColor,
                            child:
                                _isLoading
                                    ? SizedBox(
                                      height: 25,
                                      width: 25,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 3,
                                      ),
                                    )
                                    : CustomText(
                                      text: 'Add Money',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                        );
                      }
                      return Container();

                    },
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      CustomText(
                        text: 'Wallet History',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          context.pushNamed(RoutesConstant.TRANSACTION_HISTORY);
                        },
                        child: CustomText(
                          text: 'View More',
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: ColorsRes.appColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),

                  WalletTransactionList(enableRefresh: false,),
                  SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
