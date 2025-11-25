import 'package:flutter/foundation.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/notification_model.dart';
import 'package:game_on/res/repo/notification_repo.dart';

class NotificationViewModel with ChangeNotifier {
  final _notificationRepo = NotificationRepository();

  ApiResponse<NotificationModel> _notificationModel = ApiResponse.loading();

  ApiResponse<NotificationModel> get notificationModel =>
      _notificationModel;

  void setNotificationData(ApiResponse<NotificationModel> response) {
    if (_notificationModel != response) {
      _notificationModel = response;
      notifyListeners();
    }
  }


  Future<void> serviceCenterApi() async {
    _notificationRepo.notificationApi().then((value) {
      if (value.status == 200) {
        setNotificationData(ApiResponse.completed(value));
      } else {
        if (kDebugMode) {
          print('value');
        }
        setNotificationData(ApiResponse.completed(value));
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

}
