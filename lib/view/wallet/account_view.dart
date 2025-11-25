import 'package:game_on/generated/assets.dart';
import 'package:game_on/main.dart';
import 'package:game_on/res/aap_colors.dart';
import 'package:game_on/res/components/app_bar.dart';
import 'package:game_on/res/components/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:game_on/utils/routes/routes_name.dart';

class AccountView extends StatefulWidget {
  final String? name;
  final String? branch;
  final String? accountNumber;
  final String? upiId;
  final String? bankName;
  final String? ifscCode;
  const AccountView({
    super.key,
    this.name,
    this.branch,
    this.accountNumber,
    this.upiId,
    this.bankName,
    this.ifscCode,
  });

  @override
  State<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  @override
  Widget build(BuildContext context) {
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
              text: 'Bank account',
              fontWeight: FontWeight.w900,
              fontSize: 20,
              color: AppColors.whiteColor,
            ),
            gradient: AppColors.primaryGradient),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: height * 0.01,
              ),
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: AppColors.unSelectedColor,
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: height * 0.06,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(10),
                              topLeft: Radius.circular(10)),
                          gradient: AppColors.loginSecondaryGrad,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   Name",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.name.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   Account Number",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.accountNumber.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   Bank Name",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.bankName.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   Branch",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.branch.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   IFSC",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.ifscCode.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 5, left: 10, right: 10),
                        child: Container(
                          height: height * 0.07,
                          color: AppColors.darkColor,
                          child: Row(
                            children: [
                              SizedBox(
                                width: width * 0.45,
                                child: textWidget(
                                    text: "   UPI-ID",
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.whiteColor),
                              ),
                              Container(
                                child: textWidget(
                                    text: widget.upiId.toString(),
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: height * 0.02,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RoutesName.addBankAccount);
                },
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Container(
                    width: width,
                    padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                    decoration: BoxDecoration(
                        gradient: AppColors.unSelectedColor,
                        borderRadius: BorderRadiusDirectional.circular(10)),
                    child: Column(
                      children: [
                        const SizedBox(width: 15),
                        Image.asset(
                          Assets.iconsAddBank,
                          height: 60,
                        ),
                        const SizedBox(width: 15),
                        textWidget(
                            text: 'Add a bank account number',
                            color: AppColors.whiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w900),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
