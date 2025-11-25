import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:game_on/model/user_model.dart';

class UserViewModel with ChangeNotifier {
  Future<bool> saveUser(int userId) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    await sp.setInt('userId', userId); // Store as int
    notifyListeners();
    return true;
  }

  Future<UserModel> getUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('userId') ?? 0;
    return UserModel(id: id);
  }


  Future<bool> remove() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return await sp.remove('userId');
  }
}
