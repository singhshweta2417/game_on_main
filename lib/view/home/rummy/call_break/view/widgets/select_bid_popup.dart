import 'package:flutter/material.dart';
import 'package:game_on/main.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_color.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:game_on/view/home/rummy/call_break/view_model/services/game_service_view_model.dart';
import 'package:provider/provider.dart';
class SelectBidPopup extends StatefulWidget {
  const SelectBidPopup({super.key});

  @override
  State<SelectBidPopup> createState() => _SelectBidPopupState();
}

class _SelectBidPopupState extends State<SelectBidPopup>{

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<GameServiceViewModel>(context, listen: false).startBidTimer(context);
    });
  }
  @override
  Widget build(BuildContext context) {
    final gameCon =Provider.of<GameServiceViewModel>(context);
    final cardCon =Provider.of<CardController>(context);
    return Material(
      color: Colors.transparent,
      child: Container(
          color: Colors.transparent,
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if(cardCon.bottomCardImages.isNotEmpty)
            Wrap(
              alignment: WrapAlignment.center,
              runSpacing: -20,
              spacing: -30,
              children:List.generate(cardCon.bottomCardImages.length, (index){
                return Image.asset(cardCon.bottomCardImages[index].cardImage,height: 90,width: 75,);
              }),

            ),
            AppConstant.spaceHeight20,
            Container(
              alignment: Alignment.center,
              width: screenWidth,
              padding: AppPadding.screenPadding,
              decoration: BoxDecoration(
                color:const Color(0xff002a5a),
               border:Border.all(color: AppColor.scoreYouColor,width: 2),
                borderRadius: BorderRadius.circular(25)
              ),
               child: Column(
                children: [
                titleMedium(text: "Select your bid",),
                AppConstant.spaceHeight10,
                  Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 20,
                  children:List.generate(13, (index){
                    bool isSelected = gameCon.selectedBid == index;
                    return GestureDetector(
                      onTap: (){
                        gameCon.setSelectedBid(index);
                      },
                      child: Container(
                        margin: const EdgeInsets.all(5),
                        width: 50,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: AppBorders.defaultRadius,
                          border: Border.all(color: AppColor.white.withAlpha(100),width: 1),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors:  isSelected
                                ? [AppColor.amountBtnGreen,AppColor.amountBtnGreen,]
                                : [const Color(0xff0e6bd9), const Color(0xff084ea1)],
                          ),
                        ),
                        child: headingBold(text: "${index + 1}"),
                      ),
                    );

                  }),
                ),
                  AppConstant.spaceHeight10,
                   titleMedium(text: "🕓 Match start in ${gameCon.remainingSeconds}s"),
                   AppConstant.spaceHeight10,
                    GestureDetector(
                    onTap: () async{
                  // gameCon.startProgressBid();
                  gameCon.confirmBidSelection();
                  Navigator.pop(context);
                  gameCon.stopBidTimer();
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    // color:AppColor.amountBtnGreen, // Background color
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child:Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Directionality(
                          textDirection: TextDirection.ltr,
                          child: LinearProgressIndicator(
                            value: gameCon.progressBid,
                            backgroundColor: AppColor.lightGreen,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColor.darkGreen),
                            minHeight: 50,
                          ),
                        ),
                      ),
                      titleMedium(text: "CONFORM BID",color: AppColor.white)
                    ],
                  ),
                ),
              ),



              ],
            ),

            ),
            Container(height: 20,width: screenWidth,color:AppColor.black,)

          ],
        ),
      ),
    );
  }
}
