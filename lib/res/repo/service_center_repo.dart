import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/about_us_model.dart';
import 'package:game_on/model/change_aviator_list_model.dart';
import 'package:game_on/res/api_urls.dart';

class ServiceCenterRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<ServiceCenterModel> serviceCenterApi(dynamic data) async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse(ApiUrl.serviceCenterUrl + data);
      return ServiceCenterModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during serviceCenterApi: $e');
      }
      rethrow;
    }
  }
  
  ///Update Change Avatar

  Future<dynamic> updateAvatarApi(dynamic data) async {
    try {
      dynamic response =
      await _apiServices.getPostApiResponse(ApiUrl.updateAvatarApi, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during updateAvatarApi: $e');
      }
      rethrow;
    }
  }
  
  ///Change Avatar

  Future<ChangeAvatarModel> changeAvatarApi() async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse(ApiUrl.changeAvatarList);
      return ChangeAvatarModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during changeAvatarApi: $e');
      }
      rethrow;
    }
  }
  
  
  
}
