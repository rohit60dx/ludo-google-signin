import 'package:background_task/model/get_tenant_id_model.dart';
import 'package:background_task/widgets/common_snackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://apiv2.wriporting.com", // Replace with your base URL
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    ),
  );

  // Optional: Add interceptors for logging, auth token, etc.
  static void init() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          debugPrint("🌐 REQUEST: ${options.method} ${options.path}");
          debugPrint("📤 Data: ${options.data}");
          debugPrint("🔑 Headers: ${options.headers}");
          handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint("✅ RESPONSE [${response.statusCode}]");
          handler.next(response);
        },
        onError: (DioException e, handler) {
          debugPrint("❌ ERROR: ${e.response?.statusCode} ${e.message}");
          handler.next(e);
        },
      ),
    );
  }

  static Future<GetTenantIdModel> getTenantId({
    required String tenantName,
  }) async {
    try {
      final response = await _dio.post(
        "/api/services/app/Account/IsTenantAvailable",
        data: {"tenancyName": tenantName},
        options: Options(
          headers: {
            // You can override or add headers here
            // "Authorization": "Bearer $token",
          },
        ),
      );

      // Success
      if (response.data['result']['tenantId'] !=null) {
        return GetTenantIdModel.fromJson(response.data); // returns JSON map
      } else {
         DialogHelper.error('Tenant Id is not valid');
      }
    } on DioException catch (e) {
      // Handle different types of errors
      if (e.response != null) {
        // Server responded with error status (4xx, 5xx)
        debugPrint("Server Error: ${e.response?.data}");
        throw Exception(e.response?.data['message'] ?? "Server error");
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw Exception("Connection timeout. Please try again.");
      } else if (e.type == DioExceptionType.badResponse) {
        throw Exception("Invalid response from server");
      } else {
        throw Exception("No internet connection");
      }
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }

    // Ensure the function never completes normally without returning a value.
    throw Exception("Failed to fetch tenant id");
  }
}
