import 'package:game_on/res/api_urls.dart';

class WinGoApiUrl{
  // base url
  static const String baseUrl = ApiUrl.configModel;
  //wingo api url
  static const String wingoBet = "${baseUrl}bets_new";
  static const String winGoMyBetHis = "${baseUrl}bet_history";
  static const String wingoWinAmount = "${baseUrl}win-amount?userid=";
  static const String winGoGameHis = "${baseUrl}results?limit=10&game_id=";
  static const String winGoLastResult = "${baseUrl}last_five_result?limit=5&game_id=";
  //wingo socket url
  static const String wingoSocketUrl = "https://aviatorudaan.com/";
  static const String wingoEventOne = "demoF_wingo1";
  static const String wingoEventThree = "demoF_wingo3";
  static const String wingoEventFive = "demoF_wingo5";
  static const String wingoEventTen = "demoF_wingo30";

}
