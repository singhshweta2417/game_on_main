import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/model/block_chain/third_party_wallet_model.dart';
import 'package:game_on/res/api_urls.dart';

class ThirdPartyWalletRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<ThirdPartyWalletModel> thirdPartyWalletApi(dynamic data) async {
    try {
      dynamic response = await _apiServices
          .getGetApiResponse(ApiUrl.thirdPartyWalletUrl + data);
      return ThirdPartyWalletModel.fromJson(response);
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during thirdPartyWalletApi: $e');
      }
      rethrow;
    }
  }
}
