import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:learn/screen/login.dart';

class ApiService {

  late Dio dio;

  // ✅ Initialize navigatorKey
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

          // "Authorization": "Bearer ",
        },
      ),
    );

    // ✅ Interceptor
    dio.interceptors.add(

      InterceptorsWrapper(

        onError: (
            DioException e,
            ErrorInterceptorHandler handler,
            ) {

          // ✅ Handle Unauthorized Error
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

  // ✅ API Call
  Future<Response> sendOtp(
      Map<String, dynamic> body,
      ) async {

    return await dio.post(

      "send-otp/",

      data: body,
    );
  }

  Future<Response> verifyOtp( Map<String, dynamic> body,
      ) async {
    return await dio.post("verify-otp/", data: body);
  }
}