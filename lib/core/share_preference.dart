import 'dart:convert';
import 'dart:ffi';

import 'package:shared_preferences/shared_preferences.dart';
class SharePreference {
  static late final SharedPreferences _preferences;
  static Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  /// Storage keys
  static const _userId = 'userId';
  static const _customerId = 'customerId';
  static const _token = 'token';
  static const _deviceId = 'deviceId';
  static const _isOtpCompleted = 'isOtpCompleted';
  static const _isFromPage = 'isFromPage';
  static const _pageName = 'pageName';
  static const _mobileNumber = 'mobileNumber';
  static const _isCategoryCompleted = 'isCategoryCompleted';
  static const _userName = 'userName';
  static const _isFromTab = 'isFromTab';
  static const _walletBalance = '0';
  static const _ptrCode = 'ptrCode';
  static const _aadhaarFront = 'aadhaarFront';
  static const _aadhaarBack = 'aadhaarBack';
  static const _drivingFront = 'drivingFront';
  static const _drivingBack = 'drivingBack';
  static const _idCard = 'idCard';
  static const _panCardFront = 'panCardFront';
  static const _aadhaarStatus = 'aadhaarStatus';
  static const _docStatus = 'docStatus';
  static const _panStatus = 'panStatus';
  static const _drivingStatus = 'drivingStatus';
  static const _iDStatus = 'iDStatus';
  static const _vehicleCategory = 'vehicleCategory';
  static const _readStatus = 'readStatus';
  static const _isFrom = 'isFrom';
  static const _planId = 'planId';
  static const _planStatus = 'planStatus';
  static const _accountStatus = 'accountStatus';
  static const _supportNumber = 'supportNumber';
  static const _supportEmail = 'supportEmail';
  static const _profilePicture = 'profilePicture';
  static const _notificationStatus = 'notificationStatus';
  static const _notificationSoundStatus = 'Yes';
  static const _appVersion = 'appVersion';
  static const _imagePath = 'imagePath';
  static const _subscriptionStatus = 'subscriptionStatus';
  static const _stateName = 'stateName';
  static const _stateId = 'stateId';
  static const _cityName = 'cityName';
  static const _pickupCityName = 'pickupCityName';
  static const _pickupCityId = 'pickupCityId';
  static const _pickupStateName = 'pickupStateName';
  static const _pickupStateId = 'pickupStateId';
  static const _cityId = 'cityId';


  static const _DropCityName = 'pickupCityName';
  static const _DropCityId = 'pickupCityId';
  static const _DropStateName = 'pickupStateName';
  static const _DropStateId = 'pickupStateId';
  static const _triptype = 'tripType';
  static const _packageId = 'packageId';
  static const _tripMode = 'tripMode';
  static const _airportId = 'airportId';
  static const _forAirportCityId = 'forAirportCityId';
  static set setAirportCityId(String value) => _preferences.setString(_forAirportCityId, value);
  static get getAirportCityId => _preferences.getString(_forAirportCityId)??'';
  static set setAirportId(String value) => _preferences.setString(_airportId, value);
  static get getAirportId => _preferences.getString(_airportId)??'';
  static const _payableAmount = '';
  static const _selectedVendorDataKey = 'selectedVendorData';
 static String? get payableAmount =>_preferences.getString(_payableAmount);
static set setPayableAmount(String value)=>_preferences.setString(_payableAmount, value);
  static String? get tripMode => _preferences.getString(_tripMode);
  static set setTripMode(String value) => _preferences.setString(_tripMode, value);
static String? get packageId => _preferences.getString(_packageId);
static set setPackageId(String value) => _preferences.setString(_packageId, value);
  static String? get tripType =>_preferences.getString(_triptype);
  static set setTripType(String value)=> _preferences.setString(_triptype, value);
  static String get getUserId => _preferences.getString(_userId) ?? '';
  static set setUserId(String value) => _preferences.setString(_userId, value);
  static String get getCustomerId => _preferences.getString(_customerId) ?? '';
  static set setCustomerId(String value) => _preferences.setString(_customerId, value);
  //!token
  static String get getToken => _preferences.getString(_token) ?? '';
  static set setToken(String value) => _preferences.setString(_token, value);
  //!device id
  static String get getDeviceId => _preferences.getString(_deviceId) ?? '';
  static set setDeviceId(String value) => _preferences.setString(_deviceId, value);
  //!Is Profile Completed
  static String get getIsOtpCompleted => _preferences.getString(_isOtpCompleted) ?? '';
  static set setIsOtpCompleted(String value) => _preferences.setString(_isOtpCompleted, value);
  //!is From page
  static String get getIsFromPage => _preferences.getString(_isFromPage) ?? '';
  static set setIsFromPage(String value) => _preferences.setString(_isFromPage, value);
  //!page name
  static String get getPageName => _preferences.getString(_pageName) ?? '';
  static set setPageName(String value) => _preferences.setString(_pageName, value);
  //!Mobile Number
  static String get getMobileNumber => _preferences.getString(_mobileNumber) ?? '';
  static set setMobileNumber(String value) => _preferences.setString(_mobileNumber, value);
  //!User Name
  static String get getUserName => _preferences.getString(_userName) ?? '';
  static set setUserName(String value) => _preferences.setString(_userName, value);
  //!Is Category completed
  static String get getIsCategoryCompleted => _preferences.getString(_isCategoryCompleted) ?? '';
  static set setIsCategoryCompleted(String value) => _preferences.setString(_isCategoryCompleted, value);

  //!Is from tab
  static String get getIsFromTab => _preferences.getString(_isFromTab) ?? '';
  static set setIsFromTab(String value) => _preferences.setString(_isFromTab, value);

  //!wallets balance tab
  static String get getWalletBalance => _preferences.getString(_walletBalance) ?? '';
  static set setWalletBalance(String value) => _preferences.setString(_walletBalance, value);

  //!wallets balance tab
  static String get getPtrCode => _preferences.getString(_ptrCode) ?? '';
  static set setPtrCode(String value) => _preferences.setString(_ptrCode, value);



  //!Aadhaar Front
  static String get getAadhaarFront => _preferences.getString(_aadhaarFront) ?? '';
  static set setAadhaarFront(String value) => _preferences.setString(_aadhaarFront, value);
  //!Aadhaar Back
  static String get getAadhaarBack => _preferences.getString(_aadhaarBack) ?? '';
  static set setAadhaarBack(String value) => _preferences.setString(_aadhaarBack, value);

  //!Id Card
  static String get getIdCard => _preferences.getString(_idCard) ?? '';
  static set setIdCard(String value) => _preferences.setString(_idCard, value);

  //!Driving Front
  static String get getDrivingFront => _preferences.getString(_drivingFront) ?? '';
  static set setDrivingFront(String value) => _preferences.setString(_drivingFront, value);
  //!Aadhaar Back
  static String get getDrivingBack => _preferences.getString(_drivingBack) ?? '';
  static set setDrivingBack(String value) => _preferences.setString(_drivingBack, value);

  //!Pan Card Front
  static String get getPanCardFront => _preferences.getString(_panCardFront) ?? '';
  static set setPanCardFront(String value) => _preferences.setString(_panCardFront, value);

  //!Aadhaar Card Status
  static String get getAadhaarStatus => _preferences.getString(_aadhaarStatus) ?? '';
  static set setAadhaarStatus(String value) => _preferences.setString(_aadhaarStatus, value);

  //!Pan Card Status
  static String get getPanStatus => _preferences.getString(_panStatus) ?? '';
  static set setPanStatus(String value) => _preferences.setString(_panStatus, value);

  //!Driving Licence Status
  static String get getDrivingStatus => _preferences.getString(_drivingStatus) ?? '';
  static set setDrivingStatus(String value) => _preferences.setString(_drivingStatus, value);

  //!Id Card Status
  static String get getIdStatus => _preferences.getString(_iDStatus) ?? '';
  static set setIdStatus(String value) => _preferences.setString(_iDStatus, value);


  //!Category Card Status
  static String get getVehicleCategory => _preferences.getString(_vehicleCategory) ?? '';
  static set setVehicleCategory(String value) => _preferences.setString(_vehicleCategory, value);

   //!Category Card Status
  static String get getIsFrom => _preferences.getString(_vehicleCategory) ?? '';
  static set setIsFrom(String value) => _preferences.setString(_vehicleCategory, value);

   // is from page read status
  static bool get getReadStatus => _preferences.getBool(_readStatus) ?? false;
  static set setReadStatus(bool value) => _preferences.setBool(_readStatus, value);

  // is from page read status
  static String get getPlanId => _preferences.getString(_planId) ?? '';
  static set setPlanId(String value) => _preferences.setString(_planId, value);
  // plan status
  static String get getPlanStatus => _preferences.getString(_planStatus) ?? '';
  static set setPlanStatus(String value) => _preferences.setString(_planStatus, value);

  // Account status
  static String get getAccountStatus => _preferences.getString(_accountStatus) ?? '';
  static set setAccountStatus(String value) => _preferences.setString(_accountStatus, value);

  // Support number
  static String get getSupportNumber => _preferences.getString(_supportNumber) ?? '';
  static set setSupportNumber(String value) => _preferences.setString(_supportNumber, value);

  // Support Email
  static String get getSupportEmail => _preferences.getString(_supportEmail) ?? '';
  static set setSupportEmail(String value) => _preferences.setString(_supportEmail, value);
  // profile picture
  static String get getProfilePicture => _preferences.getString(_profilePicture) ?? '';
  static set setProfilePicture(String value) => _preferences.setString(_profilePicture, value);

  // Notification status
  static String get getNotificationStatus => _preferences.getString(_notificationStatus) ?? '';
  static set setNotificationStatus(String value) => _preferences.setString(_notificationStatus, value);
// Notification sound status
  static String get getNotificationSoundStatus => _preferences.getString(_notificationSoundStatus) ?? 'Yes';
  static set setNotificationSoundStatus(String value) => _preferences.setString(_notificationSoundStatus, value);


  // App Version
  static String get getAppVersion => _preferences.getString(_appVersion) ?? '';
  static set setAppVersion(String value) => _preferences.setString(_appVersion, value);

  // image path
  static String get getImagePath => _preferences.getString(_imagePath) ?? '';
  static set setImagePath(String value) => _preferences.setString(_imagePath, value);


  // Subscription Status
  static String get getSubscriptionStatus => _preferences.getString(_subscriptionStatus) ?? '';
  static set setSubscriptionStatus(String value) => _preferences.setString(_subscriptionStatus, value);

  // State Name
  static String get getStateName => _preferences.getString(_stateName) ?? '';
  static set setStateName(String value) => _preferences.setString(_stateName, value);

  // State id
  static String get getStateId => _preferences.getString(_stateId) ?? '';
  static set setStateId(String value) => _preferences.setString(_stateId, value);
  // City Name
  static String get getCityName => _preferences.getString(_cityName) ?? '';
  static set setCityName(String value) => _preferences.setString(_cityName, value);
  // Pickup City name
  static String get getPickupCityName => _preferences.getString(_pickupCityName) ?? '';
  static set setPickupCityName(String value) => _preferences.setString(_pickupCityName, value);

  // Pickup City id
  static String get getPickupCityId => _preferences.getString(_pickupCityId) ?? '';
  static set setPickupCityId(String value) => _preferences.setString(_pickupCityId, value);


  static String get getPickupStateName => _preferences.getString(_pickupStateName) ?? '';
  static set setPickupStateName(String value) => _preferences.setString(_pickupStateName, value);

  // Pickup City id
  static String get getPickupStateId => _preferences.getString(_pickupStateId) ?? '';
  static set setPickupStateId(String value) => _preferences.setString(_pickupStateId, value);


  // Pickup City name
  static String get getDropCityName => _preferences.getString(_DropCityName) ?? '';
  static set setDropCityName(String value) => _preferences.setString(_DropCityName, value);

  // Pickup City id
  static String get getDropCityId => _preferences.getString(_DropCityId) ?? '';
  static set setDropCityId(String value) => _preferences.setString(_DropCityId, value);


  static String get getDropStateName => _preferences.getString(_DropStateName) ?? '';
  static set setDropStateName(String value) => _preferences.setString(_DropStateName, value);

  // Pickup City id
  static String get getDropStateId => _preferences.getString(_DropStateId) ?? '';
  static set setDropStateId(String value) => _preferences.setString(_DropStateId, value);



  // City id
  static String get getCityId => _preferences.getString(_cityId) ?? '';
  static set setCityId(String value) => _preferences.setString(_cityId, value);
  //Delete All
  static Future<bool> deleteAll() => _preferences.clear();

  static Future<void> logOut() async {
    await _preferences.setString(_userId, '');
    await _preferences.setString(_token, '');
    await _preferences.setString(_isOtpCompleted, '');
    await _preferences.setString(_isFromPage, '');
    await _preferences.setString(_pageName, '');
    await _preferences.setString(_isCategoryCompleted, '');
    await _preferences.setString(_userName, '');
    await _preferences.setString(_isFromTab, '');
    await _preferences.setString(_walletBalance, '0');
    await _preferences.setString(_ptrCode, '0');
    await _preferences.setString(_aadhaarFront, '');
    await _preferences.setString(_aadhaarBack, '');
    await _preferences.setString(_idCard, '');
    await _preferences.setString(_panCardFront, '');
    await _preferences.setString(_drivingFront, '');
    await _preferences.setString(_drivingBack, '');
    await _preferences.setString(_docStatus, '');
    await _preferences.setString(_aadhaarStatus, '');
    await _preferences.setString(_panStatus, '');
    await _preferences.setString(_drivingStatus, '');
    await _preferences.setString(_iDStatus, '');
    await _preferences.setString(_vehicleCategory, '');
    await _preferences.setString(_isFrom, '');
    await _preferences.setString(_planId, '');
    await _preferences.setString(_planStatus, '');
    await _preferences.setString(_accountStatus, '');
    await _preferences.setString(_supportNumber, '');
    await _preferences.setString(_supportEmail, '');
    await _preferences.setString(_profilePicture, '');
    await _preferences.setString(_notificationStatus, '');
    await _preferences.setString(_notificationSoundStatus, '');
    await _preferences.setString(_appVersion, '');
    await _preferences.setString(_imagePath, '');
    await _preferences.setString(_subscriptionStatus, '');
    await _preferences.setString(_stateName, '');
    await _preferences.setString(_stateId, '');
    await _preferences.setString(_cityId, '');
    await _preferences.setString(_cityName, '');
    await _preferences.setString(_payableAmount, '');
   await clearSelectedVendorData();
  }

  static const String _keySavedList = "saved_string_list";
  static Future<void> saveUniqueStringList(List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();

    // Remove duplicates based on `id`
    final unique = <String, Map<String, dynamic>>{};
    for (var item in items) {
      final id = item["id"]?.toString() ?? "";
      if (id.isNotEmpty) unique[id] = item;
    }

    // Convert to JSON string
    final encodedList = unique.values.map((e) => jsonEncode(e)).toList();

    await prefs.setStringList(_keySavedList, encodedList);
  }

  /// Add a new string safely (avoids duplicates automatically)
  static Future<void> addUniqueItem(Map<String, dynamic> item) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_keySavedList) ?? [];
    final decoded =
    existing.map((e) => jsonDecode(e) as Map<String, dynamic>).toList();

    // Remove old entry if same id exists
    decoded.removeWhere(
            (existingItem) => existingItem["id"].toString() == item["id"].toString());

    // Add the new item
    decoded.add(item);

    // Save updated unique list
    final encoded = decoded.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList(_keySavedList, encoded);
  }

  /// Get saved list
  static Future<List<Map<String, dynamic>>> getSavedMapList() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_keySavedList) ?? [];
    return saved
        .map((e) => jsonDecode(e) as Map<String, dynamic>)
        .toList();
  }

  /// Clear saved list
  static Future<void> clearSavedMapList() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keySavedList);
  }

//vendor method

  /// Save selected vendor/booking data as Map
  static Future<void> saveSelectedVendorData(Map<String, dynamic> data) async {
    final jsonString = jsonEncode(data);
    await _preferences.setString(_selectedVendorDataKey, jsonString);
  }

  /// Get saved vendor/booking data as Map
  static Map<String, dynamic>? getSelectedVendorData() {
    final jsonString = _preferences.getString(_selectedVendorDataKey);
    if (jsonString == null) return null;
    return jsonDecode(jsonString) as Map<String, dynamic>;
  }

  /// Clear vendor/booking data
  static Future<void> clearSelectedVendorData() async {
    await _preferences.remove(_selectedVendorDataKey);
  }

}
