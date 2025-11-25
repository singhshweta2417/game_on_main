import 'package:flutter/foundation.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/customer_service_model.dart';
import 'package:game_on/res/repo/customer_service_repo.dart';

class CustomServiceViewModel with ChangeNotifier {
  final _customServiceRepo = CustomerServiceRepository();

  ApiResponse<CustomerServiceModel> customServiceModel = ApiResponse.loading();
  setCustomServiceModel(ApiResponse<CustomerServiceModel> response) {
    customServiceModel = response;
    notifyListeners();
  }

  Future<void> customerServiceApi(context) async {
    _customServiceRepo.customerServiceApi().then((value) {
      if (value.status == 200) {
        setCustomServiceModel(ApiResponse.completed(value));
      } else {
        setCustomServiceModel(ApiResponse.completed(value));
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
}
