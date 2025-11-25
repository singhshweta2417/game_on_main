import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/utils/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:provider/provider.dart';

class SplashServices {
  Future<UserModel> getUserData() => UserViewModel().getUser();
  void checkAuthentication(context) async {
    final authUser = Provider.of<GameServiceViewModel>(context, listen: false);
    getUserData().then((value) async {
      if (kDebugMode) {
        print(value.id.toString());
        print('valueId');
      }
      if (value.id == 0 || value.id == null) {
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.loginScreen);
      } else {
        authUser.setUserId(value.id.toString());
        await Future.delayed(const Duration(seconds: 3));
        Navigator.pushNamed(context, RoutesName.bottomNavBar);
      }
    }).onError((error, stackTrace) {
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
