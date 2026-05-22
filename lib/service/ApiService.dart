import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:learn/screen/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {

  late Dio dio;

  final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  ApiService() {

    dio = Dio(

      BaseOptions(

        baseUrl: "http://127.0.0.1:8000/api/",

        connectTimeout:
        const Duration(seconds: 30),

        receiveTimeout:
        const Duration(seconds: 30),

        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    dio.interceptors.add(

      InterceptorsWrapper(

        // ==============================
        // REQUEST INTERCEPTOR
        // ==============================
        onRequest: (
            RequestOptions options,
            RequestInterceptorHandler handler,
            ) async {

          // APIs that DON'T need token
          final publicApis = [
            "send-otp/",
            "verify-otp/",
          ];

          // Check current API
          bool isPublicApi =
          publicApis.contains(options.path);

          // If API requires token
          if (!isPublicApi) {

            SharedPreferences prefs =
            await SharedPreferences.getInstance();

            String? token =
            prefs.getString("token");

            if (token != null &&
                token.isNotEmpty) {

              options.headers["Authorization"] =
              "Bearer $token";
            }
          }

          return handler.next(options);
        },

        // ==============================
        // ERROR INTERCEPTOR
        // ==============================
        onError: (
            DioException e,
            ErrorInterceptorHandler handler,
            ) {

          // Unauthorized
          if (e.response?.statusCode == 401) {

            navigatorKey.currentState
                ?.pushAndRemoveUntil(

              MaterialPageRoute(

                builder: (context) =>
                    LoginScreen(),
              ),

                  (route) => false,
            );
          }

          return handler.next(e);
        },
      ),
    );
  }

  // ==============================
  // SEND OTP
  // ==============================
  Future<Response> sendOtp(
      Map<String, dynamic> body,
      ) async {

    return await dio.post(
      "send-otp/",
      data: body,
    );
  }

  // ==============================
  // VERIFY OTP
  // ==============================
  Future<Response> verifyOtp(
      Map<String, dynamic> body,
      ) async {

    return await dio.post(
      "verify-otp/",
      data: body,
    );
  }

  // ==============================
  // get All shop category API (TOKEN REQUIRED)
  // ==============================
  Future<Response> getAllShopCategory() async {

    return await dio.get(
      "get-all-categories/",
    );
  }

  // ==============================
  // PROFILE API (TOKEN REQUIRED)
  // ==============================
  Future<Response> getProfile() async {

    return await dio.get(
      "profile/",
    );
  }
}