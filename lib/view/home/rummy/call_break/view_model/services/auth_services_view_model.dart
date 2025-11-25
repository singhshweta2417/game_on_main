//
// import 'package:flutter/material.dart';
// import 'package:game_on/view/home/rummy/call_break/firebase_service/auth_services.dart';
// import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class AuthServicesViewModel with ChangeNotifier {
//   final AuthServices _authService = AuthServices();
//
//   String? errorMessage;
//   Future<void> loginOrRegister(context) async {
//     final gameSVM = Provider.of<GameServiceViewModel>(context,listen: false);
//     final userId = userIdCon.text.trim();
//     await _authService.getUser(userId).then((userData) {
//           if (userData != null && userData.exists) {
//             if (userData[AuthServices.passWord] == passCon.text.trim()) {
//               final docId = userData[AuthServices.docIdField];
//               final wallet = userData[AuthServices.walletAmount] ?? 0.0;
//               gameSVM.setWalletAmount(wallet);
//               saveUserData(docId, userId);
//               gameSVM.setUserId(docId);
//               Navigator.push(context, MaterialPageRoute(builder: (context) => AllTableScreen()),);
//             } else {
//               debugPrint("Incorrect password!");
//               // return;
//             }
//           } else {
//             _authService.registerUser(userIdCon.text.trim(), passCon.text.trim())
//                 .then((v) {
//                   final docId = v.toString();
//                   saveUserData(docId, userId);
//                   gameSVM.setUserId(docId);
//                   gameSVM.setWalletAmount(500.0);
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => AllTableScreen()),);
//                   debugPrint("User registered successfully with Doc ID: $v");
//                 });
//           }
//         })
//         .onError((error, stackTrace) {
//           debugPrint("Error during loginOrRegister");
//         });
//   }
//
//   // Future<bool> saveUserData(String docId, String userId) async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   await prefs.setString(AuthServices.docIdField, docId);
//   //   await prefs.setString('user_id', userId);
//   //   notifyListeners();
//   //   return true;
//   // }
//   //
//   // Future<String?> getDocId() async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   String? token = prefs.getString(AuthServices.docIdField);
//   //   return token;
//   // }
//   //
//   // Future<bool> removeDocId() async {
//   //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
//   //   sharedPreferences.remove(AuthServices.docIdField);
//   //   return true;
//   // }
//   //
//   // Future<String?> getUserId() async {
//   //   SharedPreferences prefs = await SharedPreferences.getInstance();
//   //   return prefs.getString('user_id');
//   // }
// }
