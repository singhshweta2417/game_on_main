import 'package:flutter/material.dart';
import 'package:game_on/helper/response/status.dart';
import 'package:game_on/res/view_model/custom_service_view_model.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';

class CustomerCareService extends StatefulWidget {
  const CustomerCareService({super.key});

  @override
  State<CustomerCareService> createState() => _CustomerCareServiceState();
}

class _CustomerCareServiceState extends State<CustomerCareService> {
  CustomServiceViewModel customServiceViewModel = CustomServiceViewModel();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CustomServiceViewModel>(context, listen: false)
          .customerServiceApi(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CustomServiceViewModel>(
      create: (BuildContext context) => customServiceViewModel,
      child: Consumer<CustomServiceViewModel>(
        builder: (context, value, _) {
          switch (value.customServiceModel.success) {
            case Success.LOADING:
              return Container();
            case Success.ERROR:
              return Container(
                  height: height * 0.3,
                  width: width * 0.6,
                  alignment: Alignment.center,
                  child: textWidget(
                      textAlign: TextAlign.center,
                      text: value.customServiceModel.message.toString(),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey));
            case Success.COMPLETED:
              if (value.customServiceModel.data!.data!.isNotEmpty) {
                final customService = value.customServiceModel.data!.data;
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
                        text: 'Customer service',
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                        color: AppColors.whiteColor,
                      ),
                      gradient: AppColors.unSelectedColor),
                  body: Stack(
                    children: [
                      Container(
                        height: height * 0.28,
                        width: width * 999,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(Assets.imagesCustomerBg),
                              fit: BoxFit.fill),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: height * 0.28,
                        ),
                        child: Container(
                          height: height * 0.7,
                          width: width * 0.999,
                          decoration: const BoxDecoration(
                              gradient: AppColors.unSelectedColor,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(30),
                                  topRight: Radius.circular(30))),
                          child: ListView.builder(
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemCount: customService?.length,
                              itemBuilder: (context, index) {
                                final customServices = customService?[index];
                                return Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(15, 5, 15, 5),
                                  child: InkWell(
                                    onTap: () {
                                      _launchURL(customServices?.link ?? '');
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.fromLTRB(
                                          10, 15, 15, 5),
                                      height: height * 0.09,
                                      width: width * 0.7,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: AppColors.darkColor,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: width * 0.02,
                                          ),
                                          Image(
                                            image: NetworkImage(
                                                customServices?.image ?? ''),
                                            height: height * 0.05,
                                          ),
                                          SizedBox(
                                            width: width * 0.02,
                                          ),
                                          textWidget(
                                            text: customServices?.name
                                                    .toString() ??
                                                '',
                                            fontWeight: FontWeight.w900,
                                            fontSize: 16,
                                            color: AppColors.whiteColor,
                                          ),
                                          const Spacer(),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: AppColors.whiteColor,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                        ),
                      )
                    ],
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

  _launchURL(String urlGet) async {
    var uri = Uri.parse(urlGet.toString());

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $uri';
    }
  }

}
