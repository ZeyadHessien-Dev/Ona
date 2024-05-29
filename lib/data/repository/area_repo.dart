import 'package:dio/dio.dart';
import 'package:newcairo/util/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../datasource/remote/dio/dio_client.dart';
import '../datasource/remote/exception/api_error_handler.dart';
import '../model/response/base/api_response.dart';

class AreaRepo {
  final DioClient dioClient;

  AreaRepo({required this.dioClient});

  Future<ApiResponse> getGovernorates() async {
    try {
      final response = await dioClient.get(AppConstants.GET_GOVERNORATES);
      return ApiResponse.withSuccess(response);
    } on DioException catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }

  Future<ApiResponse> getAreas() async {
    try {
      final response = await dioClient.get(AppConstants.GET_AREAS);
      return ApiResponse.withSuccess(response);
    } on DioException catch (e) {
      return ApiResponse.withError(ApiErrorHandler.getMessage(e));
    }
  }
}
