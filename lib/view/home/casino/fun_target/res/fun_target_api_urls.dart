import 'package:game_on/res/api_urls.dart';

class FunTargetApiUrls {
  static const baseUrl = ApiUrl.configModel;
  static const addBetApiUrl = "${baseUrl}fun_target_bet";
  static const lastResultApiUrl = "${baseUrl}fun_last_result";
  static const funWinnAmount = "${baseUrl}fun_win_amount?user_id=";
  static const takeAmount = "${baseUrl}takeamount";

  //fun target socket api
  static const funSocketUrl = "https://aviatorudaan.com";
  static const funSocketEvent = "demoF_funtarget";
}