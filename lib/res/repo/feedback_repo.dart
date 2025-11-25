import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/res/api_urls.dart';

class FeedbackRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> feedbackApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(ApiUrl.feedback, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during feedbackApi: $e');
      }
      rethrow;
    }
  }
}
