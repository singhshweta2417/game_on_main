import 'package:flutter/material.dart';
import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_color.dart';
import 'package:game_on/view/home/rummy/call_break/res/app_constant.dart';
import 'package:game_on/view/home/rummy/call_break/res/const_text.dart';
import 'package:game_on/view/home/rummy/call_break/view/controller/card_controller.dart';
import 'package:provider/provider.dart';
import '../view_model/services/game_service_view_model.dart';

class AllTableScreen extends StatefulWidget {
  const AllTableScreen({super.key});

  @override
  State<AllTableScreen> createState() => _AllTableScreenState();
}

class _AllTableScreenState extends State<AllTableScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final res = Provider.of<CardController>(context, listen: false);
      final game = Provider.of<GameServiceViewModel>(context, listen: false);
      final profile = Provider.of<ProfileViewModel>(context, listen: false);
      game.resetGameVariables(res);
      profile.profileApi(context); // here I changed refresh wallet to my wallet
      // game.refreshWalletAmount();//profile's wallet refresh
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<CardController, ProfileViewModel>(
        builder: (context, cardCon, profile, child) {
      return Scaffold(
        backgroundColor: AppColor.allTableBgColor,
        appBar: AppBar(
          leadingWidth: screenWidth,
          leading: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                const Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColor.white,
                ),
                AppConstant.spaceWidth10,
                Image.asset(Assets.categoryIcLauncher),
                AppConstant.spaceWidth10,
                const CircleAvatar(
                  backgroundColor: AppColor.darkPurpleColor,
                  radius: 15,
                  child: Icon(
                    Icons.question_mark_outlined,
                    color: AppColor.white,
                    size: 15,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    height: 30,
                    decoration: const BoxDecoration(
                        color: Color(0xff01aa65),
                        borderRadius: AppBorders.smallRadius),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.wallet_rounded,
                          color: AppColor.white,
                        ),
                        AppConstant.spaceWidth3,
                        ConstText(
                          text: "₹${profile.balance}",
                          fontWeight: AppConstant.extraBold,
                        ),
                        AppConstant.spaceWidth3,
                        Container(
                          width: 0.5,
                          color: AppColor.white,
                        ),
                        AppConstant.spaceWidth5,
                        const Icon(
                          Icons.add,
                          color: AppColor.white,
                          size: 14,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          backgroundColor: AppColor.allTableBgColor,
        ),
        body: Column(
          children: [
            AppConstant.spaceHeight20,
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(cardCon.personFilterList.length, (index) {
                bool isSelected = index == cardCon.selectedFilterIndex;
                return GestureDetector(
                  onTap: () {
                    cardCon.setFilter(index);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                    decoration: BoxDecoration(
                        borderRadius: AppBorders.mediumRadius,
                        color: isSelected
                            ? AppColor.purpleColor
                            : AppColor.darkPurpleColor),
                    child: ConstText(
                      text: cardCon.personFilterList[index],
                      color:
                          isSelected ? AppColor.white : AppColor.hintTextColor,
                      fontWeight: AppConstant.medium,
                    ),
                  ),
                );
              }),
            ),
            AppConstant.spaceHeight20,
            elementsMedium(
              text: "ALL TABLE",
              color: AppColor.hintTextColor,
            ),
            AppConstant.spaceHeight10,
            Expanded(
              child: ListView.builder(
                itemCount: cardCon.filteredTableData.length,
                itemBuilder: (context, index) {
                  final table = cardCon.filteredTableData[index];
                  return GestureDetector(
                    onTap: () async {
                      cardCon.handelRoomCreationWalletAmountDeduct(
                          context, table);
                    },
                    child: Container(
                      margin: AppPadding.screenPadding,
                      decoration: const BoxDecoration(
                        borderRadius: AppBorders.smallRadius,
                        color: AppColor.purpleColor,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: AppPadding.screenPadding,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    elementsBold(
                                        text: "⚡Win ${table["winX"]}x ",
                                        color: AppColor.goldenColor),
                                    ConstText(
                                      text: "₹${table["winAmount"]}",
                                      fontSize: AppConstant.fontSizeLarge,
                                    ),
                                    AppConstant.spaceHeight5,
                                    Container(
                                      width: screenWidth * 0.15,
                                      height: 1,
                                      color:
                                          AppColor.hintTextColor.withAlpha(50),
                                    )
                                  ],
                                ),
                                Container(
                                  alignment: Alignment.center,
                                  height: 40,
                                  width: screenWidth * 0.3,
                                  decoration: const BoxDecoration(
                                      color: AppColor.amountBtnGreen,
                                      borderRadius: AppBorders.smallRadius),
                                  child: ConstText(
                                    text: "₹${table["entry"]}",
                                    fontWeight: AppConstant.extraBold,
                                  ),
                                )
                              ],
                            ),
                          ),
                          AppConstant.spaceHeight20,
                          Container(
                            height: 40,
                            decoration: const BoxDecoration(
                                color: AppColor.darkPurpleColor,
                                borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8))),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.person,
                                  color: AppColor.hintTextColor,
                                  size: 13,
                                ),
                                AppConstant.spaceWidth3,
                                elementsMedium(
                                    text: "${table["players"]}P",
                                    color: AppColor.hintTextColor),
                                AppConstant.spaceWidth5,
                                const CircleAvatar(
                                  radius: 4,
                                  backgroundColor: AppColor.purpleColor,
                                ),
                                AppConstant.spaceWidth5,
                                const Icon(
                                  Icons.card_giftcard,
                                  color: AppColor.hintTextColor,
                                  size: 13,
                                ),
                                AppConstant.spaceWidth3,
                                elementsMedium(
                                    text: "${table["rounds"]} Rounds",
                                    color: AppColor.hintTextColor),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
        // bottomSheet: WinnerScreen(),
      );
    });
  }
}
