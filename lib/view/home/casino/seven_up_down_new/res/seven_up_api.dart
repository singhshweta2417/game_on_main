import 'package:game_on/res/api_urls.dart';

class ApiUrl7Up {
  static const String baseUrl = ApiUrl.configModel;

  ///7up api
  static const String betPlacedSevenUp = '${baseUrl}bets_new';
  static const String lastResultSevenUp = '${baseUrl}last_five_result?game_id=';
  static const String gameHistorySevenUp = '${baseUrl}bet_history';
  static const String winPopupSevenUp = '${baseUrl}win-amount';

  static const String sevenUpSocketUrl = 'https://aviatorudaan.com/';
  static const String sevenUpSocketEventName = 'test7up';
}
