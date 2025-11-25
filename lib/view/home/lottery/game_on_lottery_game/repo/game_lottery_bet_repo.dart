import 'package:flutter/foundation.dart';
import 'package:game_on/helper/network/base_api_services.dart';
import 'package:game_on/helper/network/network_api_services.dart';
import 'package:game_on/view/home/lottery/game_on_lottery_game/res/game_on_api.dart';

class GameOnBetRepository {
  final BaseApiServices _apiServices = NetworkApiServices();

  Future<dynamic> gameOnBetApi(dynamic data) async {
    try {
      dynamic response =
          await _apiServices.getPostApiResponse(GameOnApi.gameOnBet, data);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print('Error occurred during gameOnBetApi: $e');
      }
      rethrow;
    }
  }
}
