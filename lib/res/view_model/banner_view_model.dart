import 'package:flutter/foundation.dart';
import 'package:game_on/helper/response/api_response.dart';
import 'package:game_on/model/banner_model.dart';
import 'package:game_on/res/repo/banner_repo.dart';

class BannerViewModel with ChangeNotifier {
  final _bannerRepo = BannerRepository();

  ApiResponse<BannerModel> _bannerModel = ApiResponse.loading();

  ApiResponse<BannerModel> get bannerModel =>
      _bannerModel;

  void setBannerModel(ApiResponse<BannerModel> response) {
    if (_bannerModel != response) {
      _bannerModel = response;
      notifyListeners();
    }
  }


  Future<void> bannerApi(context) async {
    _bannerRepo.bannerApi().then((value) {
      if (value.status == 200) {
        setBannerModel(ApiResponse.completed(value));
      } else {
        setBannerModel(ApiResponse.completed(value));
        if (kDebugMode) {
          print('value');
        }
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print('error: $error');
      }
    });
  }
}
