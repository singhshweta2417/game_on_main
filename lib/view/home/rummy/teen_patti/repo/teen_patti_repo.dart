import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/rummy/teen_patti/res/teen_patti_api.dart';

class TeenPattiRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> teenPattiResultApi(dynamic data) async {
    try {
      dynamic response = await _apiServices.getPostApiResponse(
          TeenPattiApiUrl.teenPattiResultUrl, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during teenPattiResultApi: $e');
      }
      rethrow;
    }
  }
}
