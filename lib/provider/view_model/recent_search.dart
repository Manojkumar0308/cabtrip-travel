// import 'dart:convert';
//
// import 'package:customer/core/share_preference.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class RecentSearchCity with ChangeNotifier{
//   List<Map<String,dynamic>> _recentSearches = [];
//   List<Map<String,dynamic>> _recentAirportSearches = [];
//   List<Map<String,dynamic>> get recentSearches => _recentSearches;
//   List<Map<String,dynamic>> get recentAirportSearches => _recentAirportSearches;
//   Future<void> addRecentSearch(Map<String,dynamic> city) async{
//     final pref = await SharedPreferences.getInstance();
//     _recentSearches.removeWhere((item)=>item['id']==city['id']);
//     _recentSearches.insert(0, city);
//     if(_recentSearches.length>10){
//       _recentSearches = _recentSearches.sublist(0,10);
//     }
//     final cityList = _recentSearches.map((e)=>json.encode(e)).toList();
//     await pref.setStringList('recentSearchedCities', cityList);
//
//     notifyListeners();
//
//   }
//
//
//   //for airport
//   Future<void> addRecentAirportSearch(Map<String,dynamic> city) async{
//     final pref = await SharedPreferences.getInstance();
//     _recentAirportSearches.removeWhere((item)=>item['id']==city['id']);
//     _recentAirportSearches.insert(0, city);
//     if(_recentAirportSearches.length>10){
//       _recentAirportSearches = _recentAirportSearches.sublist(0,10);
//     }
//     final airportList = _recentAirportSearches.map((e)=>json.encode(e)).toList();
//     await pref.setStringList('recentSearchedAirports', airportList);
//
//     notifyListeners();
//
//   }
//
//   //for airport
//   Future<void> loadRecentAirportSearches() async {
//     final prefs = await SharedPreferences.getInstance();
//     final airports =    prefs.getStringList('recentSearchedAirports');
//     _recentAirportSearches = airports!.map((e)=>Map<String,dynamic>.from(json.decode(e))).toList();
//     notifyListeners();
//   }
//
//
//   Future<void> loadRecentSearches() async {
//     final prefs = await SharedPreferences.getInstance();
//     final cities = prefs.getStringList('recentSearchedCities');
//
//     // If cities is null, initialize an empty list
//     if (cities != null) {
//       _recentSearches = cities
//           .map((e) => Map<String, dynamic>.from(json.decode(e)))
//           .toList();
//     } else {
//       _recentSearches = [];
//     }
//
//     notifyListeners();
//   }
//
// }

import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecentSearchCity with ChangeNotifier {
  List<Map<String, dynamic>> _recentSearches = [];
  List<Map<String, dynamic>> _recentAirportSearches = [];

  List<Map<String, dynamic>> get recentSearches => _recentSearches;
  List<Map<String, dynamic>> get recentAirportSearches => _recentAirportSearches;

  // ----------------- CITY SEARCH -----------------
  Future<void> addRecentSearch(Map<String, dynamic> city) async {
    final pref = await SharedPreferences.getInstance();

    _recentSearches.removeWhere((item) => item['id'] == city['id']);
    _recentSearches.insert(0, city);

    if (_recentSearches.length > 10) {
      _recentSearches = _recentSearches.sublist(0, 10);
    }

    final cityList = _recentSearches.map((e) => json.encode(e)).toList();
    await pref.setStringList('recentSearchedCities', cityList);
    notifyListeners();
  }

  Future<void> loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final cities = prefs.getStringList('recentSearchedCities');

    if (cities != null) {
      _recentSearches =
          cities.map((e) => Map<String, dynamic>.from(json.decode(e))).toList();
    } else {
      _recentSearches = [];
    }
    notifyListeners();
  }

  Future<void> clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('recentSearchedCities');
    _recentSearches.clear();
    notifyListeners();
  }

  // ----------------- AIRPORT SEARCH -----------------
  Future<void> addRecentAirportSearch(Map<String, dynamic> city) async {
    final pref = await SharedPreferences.getInstance();

    _recentAirportSearches.removeWhere((item) => item['id'] == city['id']);
    _recentAirportSearches.insert(0, city);

    if (_recentAirportSearches.length > 10) {
      _recentAirportSearches = _recentAirportSearches.sublist(0, 10);
    }

    final airportList =
    _recentAirportSearches.map((e) => json.encode(e)).toList();
    await pref.setStringList('recentSearchedAirports', airportList);
    notifyListeners();
  }

  Future<void> loadRecentAirportSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final airports = prefs.getStringList('recentSearchedAirports');

    // ✅ Safe null check to avoid crash on first app launch
    if (airports != null) {
      _recentAirportSearches =
          airports.map((e) => Map<String, dynamic>.from(json.decode(e))).toList();
    } else {
      _recentAirportSearches = [];
    }
    notifyListeners();
  }

  Future<void> clearRecentAirportSearches() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('recentSearchedAirports');
    _recentAirportSearches.clear();
    notifyListeners();
  }
}
