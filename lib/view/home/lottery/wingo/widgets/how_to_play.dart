
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:game_on/res/view_model/service_center_view_model.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_btn.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:provider/provider.dart';

class HowToPlay extends StatefulWidget {
  final String type;
  const HowToPlay({super.key, required this.type});

  @override
  State<HowToPlay> createState() => _HowToPlayState();
}

class _HowToPlayState extends State<HowToPlay> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ServiceCenterViewModel>(context, listen: false)
          .serviceCenterApi(widget.type);
    });
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<ServiceCenterViewModel>(context).serviceModel?.data;
    return AlertDialog(
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14))),
      content: SizedBox(
        height: height * 0.55,
        child: Column(
          children: [
            Container(
              height: 40,
              width: width,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(Assets.imagesHowToPlayHeader),
                      fit: BoxFit.fill)),
              child: Center(
                  child: textWidget(
                      text: 'How to Play',
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      color: AppColors.whiteColor)),
            ),
            Container(
              height:  height * 0.4,
              width: width,
              color: AppColors.darkColor,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: service?.description != null &&
                          service!.description!.isNotEmpty
                          ? HtmlWidget(
                        service.description.toString(),
                        textStyle: const TextStyle(
                            color: AppColors.whiteColor, fontSize: 10),
                      )
                          : Center(
                        child: textWidget(
                            text: 'No Data Available',
                            color: AppColors.whiteColor),
                      ),
                    )),
              ),
            ),
            Container(
              height: height * 0.085,
              decoration: const BoxDecoration(
                color: AppColors.darkColor,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(10),
                    bottomLeft: Radius.circular(10)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(30, 10, 30, 15),
                child: AppBtn(
                    title: 'Close',
                    fontSize: 15,
                    onTap: () {
                      Navigator.pop(context);
                    },
                    hideBorder: true,
                    gradient: AppColors.loginSecondaryGrad),
              ),
            )
          ],
        ),
      ),
    );
  }

}
