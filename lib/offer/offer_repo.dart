import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/offer_model.dart';
import 'package:game_on/res/api_urls.dart';

class OfferRepository {
  final BaseApiServices _apiServices = NetworkApiServices();
  Future<OfferModel> offerApi() async {
    try {
      dynamic response = await _apiServices.getGetApiResponse(ApiUrl.offer);
      return OfferModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during offerApi: $e');
      }
      rethrow;
    }
  }
}
