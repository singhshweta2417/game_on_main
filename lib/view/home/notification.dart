import 'package:game_on/generated/assets.dart';
import 'package:game_on/helper/response/status.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/view_model/notification_view_model.dart';
import 'package:provider/provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NotificationViewModel>(context, listen: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return Scaffold(
        backgroundColor: AppColors.darkColor,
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
              text: 'Notification',
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: AppColors.whiteColor,
            ),
            gradient: AppColors.unSelectedColor),
        body: Consumer<NotificationViewModel>(builder: (context, value, _) {
          switch (value.notificationModel.success) {
            case Success.LOADING:
              return Container(
                height: height * 0.7,
                width: width,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              );
            case Success.ERROR:
              return Container(
                  width: width,
                  alignment: Alignment.center,
                  child: textWidget(
                      textAlign: TextAlign.center,
                      text: value.notificationModel.message.toString(),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey));
            case Success.COMPLETED:
              if (value.notificationModel.data!.data!.isNotEmpty) {
                final service = value.notificationModel.data!.data;
                return ListView.builder(
                    itemCount: service!.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11)),
                        child: Container(
                          decoration: BoxDecoration(
                              gradient: AppColors.unSelectedColor,
                              borderRadius:
                                  BorderRadiusDirectional.circular(10)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                      Assets.iconsProNotification,
                                      scale: 1.5,
                                    ),
                                    SizedBox(
                                      width: width * 0.02,
                                    ),
                                    textWidget(
                                        text: service[index].name.toString(),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.whiteColor),
                                    const Spacer(),
                                    Image.asset(
                                      Assets.iconsDelete,
                                      scale: 1.5,
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: HtmlWidget(
                                    service[index].disc.toString(),
                                    textStyle: const TextStyle(
                                        color: AppColors.greyColor),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    });
              } else {
                return Container(
                  height: height * 0.7,
                  width: width,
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
        }),
      );
    });
  }
}
