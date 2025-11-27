// ignore_for_file: avoid_print, unused_local_variable

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:ludo_assignment/constants/app_constants.dart';
import 'package:ludo_assignment/helper/shared_prefs.dart';
import 'package:ludo_assignment/locator.dart';
import 'package:ludo_assignment/models/response_model.dart';
import 'package:ludo_assignment/services/fetch_data_exception.dart';

class Api {
  Dio dio = locator<Dio>();
  // ..options = BaseOptions(
  //   followRedirects: true,
  //   validateStatus: (status) {
  //     return status! < 500; // Accept redirect status
  //   },
  // );

  // Future<GetSchoolListModel> getSchoolList() async {
  //   try {
  //     final response = await dio.get(
  //       "${ApiConstants.apiBaseUrl}${ApiConstants.getSchoolList}",
  //     );

  //     return GetSchoolListModel.fromJson(json.decode(response.toString()));
  //   } on DioException catch (e) {
  //     throw throwException(e);
  //   }
  // }

  // Future<dynamic> signUp(Map<String, dynamic> map) async {
  //   try {
  //     final response = await dio
  //         .post(ApiConstants.apiBaseUrl + ApiConstants.signUP, data: map);

  //     return json.decode(response.toString());
  //   } on DioException catch (e) {
  //     throw throwException(e);
  //   }
  // }

 
  void commonHeader() {
    dio.options.headers['content-Type'] = 'application/json';

    dio.options.headers["Authorization"] =
        "Bearer ${SharedPrefs.prefs!.getString(SharedPrefs.authToken)}";
    print("Bearer ${SharedPrefs.prefs!.getString(SharedPrefs.authToken)}");
  }

  void loginAndRegisterHeader() {
    dio.options.headers = {
      'accept': 'application/json',
      'Content-Type': 'application/x-www-form-urlencoded',
    };
  }

  Exception throwException(DioException e) {
    if (e.response != null) {
      final error = ResponseModel.fromJson(json.decode(e.response.toString()));
      throw FetchDataException(error.message.toString());
    } else {
      if (e.type == DioExceptionType.cancel) {
        throw const SocketException(AppConstants.cancelDioToken);
      } else {
        throw const SocketException(
            "Something went wrong. No response received.");
      }
    }
  }
}
