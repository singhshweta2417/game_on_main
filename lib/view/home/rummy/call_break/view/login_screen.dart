// import 'package:call_break/main.dart';
// import 'package:call_break/res/app_color.dart';
// import 'package:call_break/res/app_constant.dart';
// import 'package:call_break/res/const_text.dart';
// import 'package:call_break/view/all_table_screen.dart';
// import 'package:call_break/view_model/services/auth_services_view_model.dart';
// import 'package:call_break/view_model/services/game_service_view_model.dart';
// import 'package:flutter/material.dart';
// import 'package:game_on/view/home/rummy/call_break/res/app_color.dart';
// import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
// import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';
// import 'package:game_on/view/home/rummy/call_break/view/all_table_screen.dart';
// import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
// import 'package:provider/provider.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
//
//
// class _LoginScreenState extends State<LoginScreen> {
//
//   @override
//   void initState() {
//    super.initState();
//    WidgetsBinding.instance.addPostFrameCallback((_)async{
//      final auth =Provider.of<AuthServicesViewModel>(context,listen:  false);
//      final card =Provider.of<GameServiceViewModel>(context,listen:  false);
//      String? userId= await auth.getDocId();
//      if(userId !=null){
//        card.setUserId(userId);
//        Navigator.push(context, MaterialPageRoute(builder: (context)=>const AllTableScreen()));
//      }
//    });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Consumer<AuthServicesViewModel>(
//         builder: (context,authVM,child) {
//           return Padding(
//             padding: AppPadding.screenPadding,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 AppConstant.spaceHeight30,
//                 ConstText(
//                   color: AppColor.black,
//                   text: 'Enter your userId and password',
//                   fontSize: AppConstant.fontSizeLarge,
//                   fontWeight: AppConstant.semiBold,
//                 ),
//                 AppConstant.spaceHeight10,
//                 AppConstant.spaceHeight30,
//                 TextField(
//                   controller: authVM.userIdCon,
//                   textAlignVertical: TextAlignVertical.center,
//                   cursorColor: AppColor.purpleColor,
//                   decoration:const InputDecoration(
//                     hintText: "Enter your userId",
//                     fillColor: AppColor.lightGreen,
//                     border:OutlineInputBorder(
//                          borderSide:BorderSide(
//                            width: 1.5,
//                               color:Colors.green,
//                          ),
//                       borderRadius: BorderRadius.all(Radius.circular(6))
//                     ),
//                   ) ,
//
//                 ),
//                 AppConstant.spaceHeight20,
//                 TextField(
//                   controller: authVM.passCon,
//                   textAlignVertical: TextAlignVertical.center,
//                   cursorColor: AppColor.purpleColor,
//                   decoration:const InputDecoration(
//                     hintText: "Enter your password",
//                     fillColor: AppColor.lightGreen,
//                     border:OutlineInputBorder(
//                         borderSide:BorderSide(
//                           width: 1.5,
//                           color:Colors.green,
//                         ),
//                         borderRadius: BorderRadius.all(Radius.circular(6))
//                     ),
//                   ) ,
//
//                 ),
//                 AppConstant.spaceHeight30,
//                  GestureDetector(
//                    onTap: () async{
//                      await authVM.loginOrRegister(context);
//                    },
//                    child: Container(
//                      alignment: Alignment.center,
//                      height:50,
//                      width: screenWidth,
//                      decoration: const BoxDecoration(
//                        borderRadius: AppBorders.smallRadius,
//                        color: AppColor.darkGreen,
//                      ),
//                      child: const ConstText(text: "Login"),
//                    ),
//                  )
//
//
//
//
//               ],
//             ),
//           );
//         }
//       ),
//     );
//   }
// }
