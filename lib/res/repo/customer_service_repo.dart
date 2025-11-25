import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/customer_service_model.dart';
import 'package:game_on/res/api_urls.dart';

class CustomerServiceRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<CustomerServiceModel> customerServiceApi() async {
    try {
      dynamic response =
          await _apiServices.getGetApiResponse(ApiUrl.customerService);
      return CustomerServiceModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during customerServiceApi: $e');
      }
      rethrow;
    }
  }
}
