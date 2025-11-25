import 'package:flutter/material.dart';
import 'package:game_on/helper/response/status.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/service_center_view_model.dart';
import 'package:provider/provider.dart';

class ChangeAvtar extends StatefulWidget {
  const ChangeAvtar({super.key});

  @override
  State<ChangeAvtar> createState() => _ChangeAvtarState();
}

class _ChangeAvtarState extends State<ChangeAvtar> {
  int selectedIndex = -1;

  ServiceCenterViewModel serviceCenterViewModel = ServiceCenterViewModel();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ServiceCenterViewModel>(context, listen: true)
          .changeAvatarApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ServiceCenterViewModel>(
      create: (BuildContext context) => serviceCenterViewModel,
      child: Consumer<ServiceCenterViewModel>(
        builder: (context, value, _) {
          switch (value.changeAvatarModel.success) {
            case Success.LOADING:
              return Container();
            case Success.ERROR:
              return Container(
                  height: height * 0.3,
                  width: width * 0.6,
                  alignment: Alignment.center,
                  child: textWidget(
                      textAlign: TextAlign.center,
                      text: value.changeAvatarModel.message.toString(),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey));
            case Success.COMPLETED:
              if (value.changeAvatarModel.data!.data!.isNotEmpty) {
                final changeAvatar = value.changeAvatarModel.data!.data;
                return Scaffold(
                  appBar: GradientAppBar(
                      leading: Padding(
                        padding: const EdgeInsets.fromLTRB(15, 5, 5, 5),
                        child: GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: const Icon(
                              Icons.arrow_back_ios_new_sharp,
                              color: Colors.white,
                            )),
                      ),
                      centerTitle: true,
                      title: textWidget(
                        text: 'Change avatar',
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                        color: AppColors.whiteColor,
                      ),
                      gradient: AppColors.unSelectedColor),
                  body: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 5.0,
                        mainAxisSpacing: 5.0,
                      ),
                      itemCount: changeAvatar?.length,
                      itemBuilder: (context, index) {
                        final bool isSelected = index == selectedIndex;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                            value.updateAvatarApi(
                                changeAvatar?[index].image.toString(),'', context);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blue : Colors.grey,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Stack(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                            fit: BoxFit.fill,
                                            image: NetworkImage(
                                              changeAvatar?[index].image ?? '',
                                            ))),
                                  ),
                                  isSelected
                                      ? const Align(
                                          alignment: Alignment.bottomRight,
                                          child: Icon(
                                            Icons.check_circle,
                                            color: AppColors.whiteColor,
                                          ))
                                      : Container()
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              } else {
                return Container(
                  alignment: Alignment.center,
                  child: textWidget(
                      text: 'No data available',
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey),
                );
              }
            case null:
          }
          return Container();
        },
      ),
    );
  }

  // UserViewModel userProvider = UserViewModel();
  //
  // List<ChangeAvatarModel> changeAvtar = [];
  // Future<void> changeAvtarApi() async {
  //   final response = await http.get(
  //     Uri.parse(ApiUrl.changeAvatarList),
  //   );
  //   if (kDebugMode) {
  //     print(ApiUrl.changeAvatarList);
  //     print('changeAvtarList');
  //   }
  //
  //   if (response.statusCode == 200) {
  //     final List<dynamic> responseData = json.decode(response.body)['data'];
  //     setState(() {
  //       changeAvtar = responseData
  //           .map((item) => ChangeAvatarModel.fromJson(item))
  //           .toList();
  //     });
  //   } else if (response.statusCode == 400) {
  //     if (kDebugMode) {
  //       print('Data not found');
  //     }
  //   } else {
  //     setState(() {
  //       changeAvtar = [];
  //     });
  //     throw Exception('Failed to load data');
  //   }
  // }
  ///
//   avtarChangeApi(context, {required String image}) async {
//     UserModel user = await userProvider.getUser();
//     String token = user.id.toString();
//     final response = await http.post(
//       Uri.parse(ApiUrl.updateAviatorApi),
//       headers: <String, String>{
//         'Content-Type': 'application/json; charset=UTF-8',
//       },
//       body: jsonEncode(<String, String>{
//         "id": token,
//         "userimage": image,
//       }),
//     );
//     var data = jsonDecode(response.body);
//     if (data["status"] == 200) {
//       Provider.of<ProfileViewModel>(context, listen: false).profileApi(context);
//       Navigator.pop(context);
//       return Utils.flushBarSuccessMessage(data['message'], context);
//     } else if (data["status"] == 401) {
//       Utils.flushBarErrorMessage(data['message'], context);
//     } else {
//       Utils.flushBarErrorMessage(data['message'], context);
//     }
//   }
}
