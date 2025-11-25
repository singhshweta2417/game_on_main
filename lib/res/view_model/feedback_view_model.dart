import 'package:flutter/foundation.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:game_on/model/user_model.dart';
import 'package:game_on/res/repo/feedback_repo.dart';
import 'package:game_on/res/view_model/user_view_model.dart';
import 'package:game_on/view/bottom/bottom_nav_bar.dart';

class FeedbackViewModel with ChangeNotifier {
  final _feedbackRepo = FeedbackRepository();

  bool _feedbackLoading = false;

  bool get loading => _feedbackLoading;

  setFeedbackLoading(bool value) {
    _feedbackLoading = value;
    notifyListeners();
  }

  UserViewModel userProvider = UserViewModel();
  Future<void> feedbackApi(dynamic description, context) async {
    setFeedbackLoading(true);
    UserModel user = await userProvider.getUser();
    String token = user.id.toString();
    Map data = {"userid": token, "description": description};
    _feedbackRepo.feedbackApi(data).then((value) {
      setFeedbackLoading(false);
      if (value["status"] == 200) {
        setFeedbackLoading(false);
        NavigateToBottom.navigateToAccount(context);
        return Fluttertoast.showToast(msg: value['message']);
      } else {
        if (kDebugMode) {
          print('value');
        }
        setFeedbackLoading(false);
        return Fluttertoast.showToast(msg: value['message']);
      }
    }).onError((error, stackTrace) {
      setFeedbackLoading(false);
      if (kDebugMode) {
        print('error: $error');
      }
      return null;
    });
  }
}
