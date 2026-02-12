class RegularExpressions {
  static final RegExp nameRegExp = RegExp(r'^[a-zA-Z]+$');
  static final RegExp emailRegExp = RegExp(
      r'^(([^<>\(\)\[\]\\.,;\s@\"]+(\.[^<>\(\)\[\]\\.,;\s@\"]+)*)|(\"[^\"]+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
  // regex of email which is accepting spaces RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
  static final RegExp phoneRegExp =
      RegExp(r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$');
  // static final RegExp usernameRegex = RegExp(r'^[a-z0-9_]{1,15}$');
}
