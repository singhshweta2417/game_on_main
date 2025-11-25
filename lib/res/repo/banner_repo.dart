import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/banner_model.dart';
import 'package:game_on/res/api_urls.dart';

class BannerRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<BannerModel> bannerApi() async {
    try {
      dynamic response =
      await _apiServices.getGetApiResponse(ApiUrl.banner);
      return BannerModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during bannerApi: $e');
      }
      rethrow;
    }
  }
}
