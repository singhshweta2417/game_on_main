import 'package:flutter/foundation.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/about_us_model.dart';
import 'package:game_on/model/change_aviator_list_model.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/repo/service_center_repo.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/utils.dart';


class ServiceCenterViewModel with ChangeNotifier {
  final _serviceCenterRepo = ServiceCenterRepository();

  ServiceCenterModel? _serviceCenterModel;

  ServiceCenterModel? get serviceModel => _serviceCenterModel;

  setServiceCenterData(ServiceCenterModel value) {
    _serviceCenterModel = value;
    notifyListeners();
  }

  Future<void> serviceCenterApi(data) async {
    _serviceCenterRepo.serviceCenterApi(data).then((value) {
      if (value.status == 200) {
        setServiceCenterData(value);
      } else {
        if (kDebugMode) {
          print('value');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///Change Avatar
  ApiResponse<ChangeAvatarModel> changeAvatarModel = ApiResponse.loading();
  setChangeAvatarModel(ApiResponse<ChangeAvatarModel> response) {
    changeAvatarModel = response;
    notifyListeners();
  }

  Future<void> changeAvatarApi(context) async {
    _serviceCenterRepo.changeAvatarApi().then((value) {
      if (value.success == "200") {
        setChangeAvatarModel(ApiResponse.completed(value));
      } else {
        setChangeAvatarModel(ApiResponse.completed(value));
        if (kDebugMode) {
          print('value');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }

  ///update Avatar

  bool _updateLoading = false;

  bool get updateLoading => _updateLoading;

  setUpdateLoading(bool value) {
    _updateLoading = value;
    notifyListeners();
  }

  Future<void> updateAvatarApi(dynamic image, dynamic userName, context) async {
    UserViewModel userProvider = UserViewModel();
    UserModel user = await userProvider.getUser();
    String token = user.id.toString();
    Map data = {"id": token, "userimage": image, "username": userName};
    _serviceCenterRepo.updateAvatarApi(data).then((value) {
      setUpdateLoading(true);
      if (value["status"] == 200) {
        setUpdateLoading(false);
        Utils.flushBarSuccessMessage(value['message'], context);
      } else {
        setUpdateLoading(false);
        Utils.flushBarErrorMessage(value["message"], context);
      }
    }).onError((error, stackTrace) {
      setUpdateLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
