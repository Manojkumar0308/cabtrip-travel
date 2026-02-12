
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';

abstract class BaseApiServices
{
  Future<dynamic> getGetApiResponse(BuildContext context,{
    String? url,
    Map<String, dynamic>? body,
  });
  Future<dynamic> getPostApiResponse(BuildContext context,  String url,
      dynamic data, {
        Map<String, String>? files,
      });

  Future <dynamic> getDeleteApiResponse(BuildContext context,String url,String data);


}