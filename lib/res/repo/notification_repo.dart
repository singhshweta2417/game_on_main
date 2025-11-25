import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/notification_model.dart';
import 'package:game_on/res/api_urls.dart';

class NotificationRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<NotificationModel> notificationApi() async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(ApiUrl.notificationApi);
      return NotificationModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during notificationApi: $e');
      }
      rethrow;
    }
  }
}
