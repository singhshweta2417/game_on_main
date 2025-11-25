import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:game_on/res/view_model/service_center_view_model.dart';
import 'package:provider/provider.dart';

class BeginnersGuideScreen extends StatefulWidget {
  const BeginnersGuideScreen({super.key});

  @override
  State<BeginnersGuideScreen> createState() => _BeginnersGuideScreenState();
}

class _BeginnersGuideScreenState extends State<BeginnersGuideScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ServiceCenterViewModel>(context, listen: false)
          .serviceCenterApi('3');
    });
  }


  @override
  Widget build(BuildContext context) {
    final service = Provider.of<ServiceCenterViewModel>(context).serviceModel?.data;
    return SafeArea(
        child: Scaffold(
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
                  text: 'Beginners Guide',
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: AppColors.whiteColor,
                ),
                gradient: AppColors.unSelectedColor),
            body: SizedBox(
              height: height,
              width: width,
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
            )));
  }
}
