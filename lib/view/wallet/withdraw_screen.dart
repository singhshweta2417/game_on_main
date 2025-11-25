import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:game_on/res/view_model/acc_view_model.dart';
import 'package:game_on/res/view_model/profile_view_model.dart';
import 'package:game_on/utils/utils.dart';
import 'package:game_on/view/wallet/account_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:game_on/view/wallet/withdrawal_history.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AddAccViewModel>(context, listen: false)
          .accountViewApi(context);
    });
  }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final userData = Provider.of<ProfileViewModel>(context);
    final accountView =
        Provider.of<AddAccViewModel>(context).accountModel.data?.data;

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
              text: 'Withdraw',
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: AppColors.whiteColor,
            ),
            actions: [
              InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const WithdrawHistory()));
                },
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: textWidget(
                      text: 'Withdraw history',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.whiteColor,
                    ),
                  ),
                ),
              ),
            ],
            gradient: AppColors.unSelectedColor),
        body: Container(
            height: height,
            width: width,
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
            decoration: const BoxDecoration(gradient: AppColors.bgGrad),
            child: ListView(shrinkWrap: true, children: [
              const SizedBox(height: 20),
              Container(
                height: height * 0.22,
                width: width,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: const DecorationImage(
                        image: AssetImage(Assets.imagesCardImage),
                        fit: BoxFit.fill)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            Image.asset(Assets.iconsDepoWallet, height: 30),
                            const SizedBox(width: 15),
                            textWidget(
                                text: 'Balance',
                                fontSize: 20,
                                color: Colors.white),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const SizedBox(width: 15),
                            Image(
                                image: const AssetImage(Assets.imagesBitCoin),
                                height: height * 0.03,
                                width: width * 0.03),
                            textWidget(
                              text: userData.balance.toStringAsFixed(2),
                              fontWeight: FontWeight.w900,
                              fontSize: 25,
                              color: AppColors.whiteColor,
                            ),
                            const SizedBox(width: 15),
                            InkWell(
                                onTap: () {
                                  userData.profileApi(context);
                                  Utils.flushBarSuccessMessage(
                                      'Wallet refresh ✔', context);
                                },
                                child: Image.asset(
                                  Assets.iconsTotalBal,
                                  height: 30,
                                )),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Pay using:",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              accountView != null && accountView.isNotEmpty
                  ? ListView.builder(
                      itemCount: accountView.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        final currentId =
                            int.parse(accountView[index].id.toString());
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
                          child: Container(
                            decoration: BoxDecoration(
                                image: const DecorationImage(
                                    image: AssetImage(
                                      Assets.imagesBankcard,
                                    ),
                                    fit: BoxFit.fill),
                                color: AppColors.contSelectColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: ListTile(
                                leading: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = currentId;
                                    });
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    alignment: Alignment.center,
                                    decoration: selectedIndex == currentId
                                        ? BoxDecoration(
                                            image: const DecorationImage(
                                                image: AssetImage(
                                                    Assets.iconsCorrect)),
                                            border: Border.all(
                                                color: Colors.transparent),
                                            borderRadius:
                                                BorderRadiusDirectional
                                                    .circular(50),
                                          )
                                        : BoxDecoration(
                                            border: Border.all(
                                                color: AppColors.whiteColor),
                                            borderRadius:
                                                BorderRadiusDirectional
                                                    .circular(50),
                                          ),
                                  ),
                                ),
                                title: textWidget(
                                    text: accountView[index].name.toString(),
                                    fontSize: width * 0.04,
                                    color: Colors.white),
                                subtitle: textWidget(
                                    text: accountView[index]
                                        .accountNumber
                                        .toString(),
                                    fontSize: width * 0.034,
                                    color: Colors.white),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.arrow_forward_ios_outlined,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => AccountView(
                                                  name: accountView[index]
                                                      .name
                                                      .toString(),
                                                  branch: accountView[index]
                                                      .branch
                                                      .toString(),
                                                  accountNumber:
                                                      accountView[index]
                                                          .accountNumber
                                                          .toString(),
                                                  upiId: accountView[index]
                                                      .upiId
                                                      .toString(),
                                                  bankName: accountView[index]
                                                      .bankName
                                                      .toString(),
                                                  ifscCode: accountView[index]
                                                      .ifscCode
                                                      .toString(),
                                                )));
                                  },
                                )),
                          ),
                        );
                      })
                  : Container(),
            ])));
  }
}
