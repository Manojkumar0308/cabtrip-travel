mixin ApiEndpoints {

  // static String apiBaseUrl = 'https://cabtriptravels.nshops.in/';
  static String apiBaseUrl = 'https://cabtriptravels.com/';
  // static String deleteAccount = 'https://www.cabtrip.in/delete-account';
  

  static String contentBase = 'Content-Type';
  static String content = 'application/json';
  static String bearerBase = 'Authorization';
  static String bearer = 'Bearer YzJjZjdjYmQ0M2M1OTE3ODU0ZTJkYjBkMDVmZmE0MzlhZDA3NjFhMA==';
  static String loginRegisterResendOtpEnd = 'apis/v1/customer/login_register';
  static String otpVerifyEnd = 'apis/v1/customer/match_otp';
  static String autologinEnd = 'apis/v1/customer/auto_login';
  static String logoutEnd = 'apis/v1/customer/logout';
  static String stateEnd = 'apis/v1/customer/state_list';
  static String cityEnd = 'apis/v1/customer/city_list';
  static String completeProfile = '${apiBaseUrl}apis/v1/customer/update_profile';
  static String createBookingOneWay = '${apiBaseUrl}apis/v1/customer/create_booking';
  static String vehicleCategory = '${apiBaseUrl}apis/v1/customer/category_list';
  static String local_packages = '${apiBaseUrl}apis/v1/customer/local_package';
  static String recharge_plan = '${apiBaseUrl}apis/v1/customer/recharge_plan';
  static String wallet_history =  '${apiBaseUrl}apis/v1/customer/wallet_history';
  static String wallet_transactions =  '${apiBaseUrl}apis/v1/customer/transaction_history';
  static String wallet_balance =  '${apiBaseUrl}apis/v1/customer/wallet_balance';
  static String driverList =  '${apiBaseUrl}apis/v1/customer/search_vendor';
  static String generatePaymentToken =  '${apiBaseUrl}apis/v1/customer/generate_payment_token';
  static String verifyPayment =  '${apiBaseUrl}apis/v1/customer/verify_transaction';
  static String bookingList =  '${apiBaseUrl}apis/v1/customer/booking_list';
  static String bookingDetail =  '${apiBaseUrl}apis/v1/customer/booking_detail';
  static String couponList =  '${apiBaseUrl}apis/v1/customer/coupon_list';
  static String confirmBooking =  '${apiBaseUrl}apis/v1/customer/confirm_booking';
  static String cancelReason =  '${apiBaseUrl}apis/v1/customer/cancel_reason';
  static String cancelBooking =  '${apiBaseUrl}apis/v1/customer/cancel_booking';
  static String assignVendor =  '${apiBaseUrl}apis/v1/customer/assign_vendor';
  static String helpSupport =  '${apiBaseUrl}apis/v1/customer/setting';
  static String notificationsList =  '${apiBaseUrl}apis/v1/customer/notification';
  static String myReferral =  '${apiBaseUrl}apis/v1/customer/my_referral_earning';
  static String deleteAccount = '${apiBaseUrl}apis/v1/customer/delete_account';
  static String bannerApi ='${apiBaseUrl}apis/v1/customer/banner';
  static String ratingApi ='${apiBaseUrl}apis/v1/customer/rating';
}




