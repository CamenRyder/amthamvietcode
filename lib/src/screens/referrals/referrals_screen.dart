import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/time_constants.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared/modules/referral_customer/bloc/referral_customer/referral_customer_bloc_public.dart';
import 'package:shared/modules/referral_customer/model/referral_response_model.dart';

class ReferralsScreen extends StatefulWidget {
  ReferralCustomerBloc referralCustomerBloc;
  ReferralResponse referralResponse;
  ReferralsScreen({
    super.key,
    required this.referralCustomerBloc,
    required this.referralResponse,
  });

  @override
  State<ReferralsScreen> createState() => _ReferralsScreenState();
}

class _ReferralsScreenState extends State<ReferralsScreen> {
  late ConfigurationBloc _configurationBloc;
  TextEditingController textController = new TextEditingController();
  String _linkReferral = "";
  @override
  void initState() {
    // TODO: implement initState
    _configurationBloc = ConfigurationController().configurationBloc;
    _configurationBloc.add(ConfigurationGetByKey());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Material(
      color: ColorConstants.white1MBKED,
      child: CustomScrollView(
        slivers: [
          SliverList(
              delegate: SliverChildListDelegate([
            Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                    child: Image.asset("assets/images/png/referrals.png"),
                  ),
                  Center(
                    child: AutoSizeText(
                      LocaleKeys.text_referal.tr(),
                      style: GlobalStyles.normalStyle.copyWith(
                          fontSize: 16,
                          color: ColorConstants.darkScaffoldBackgroundColor,
                          fontWeight: FontWeight.normal,
                          fontFamily: "SanFrancisco",
                          inherit: false),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Material(
                    color: Colors.transparent,
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: BlocListener<ConfigurationBloc, ConfigurationState>(
                      bloc: _configurationBloc,
                      listener: (context, state) {
                        print("_configurationBloc: " + state.toString());
                        if (state is ConfigurationGetByKeyDone) {
                          setState(() {
                            _linkReferral = state
                                    .configuration.result![0].confValue
                                    .toString() +
                                state.currentUserId;
                          });
                          _configurationBloc.emit(ConfigurationInitial());
                        }
                        if (state is ConfigurationError) {
                          if (state.retCode == null) {
                            showErrorDialog(context, state.message.toString(),
                                () {
                              Navigator.pop(context);
                            });
                          } else {
                            showErrorDialog(
                                context, getCodeECS(int.parse(state.retCode!)),
                                () {
                              Navigator.pop(context);
                            });
                          }
                          _configurationBloc.emit(ConfigurationInitial());
                        }
                      },
                      child: InkWell(
                        onTap: () {
                          Share.share(_linkReferral);
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          width: double.infinity,
                          height: 100,
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 35,
                                backgroundImage: AssetImage(
                                    "assets/images/png/referrals.png"),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  AutoSizeText(
                                    LocaleKeys.share_my_link.tr(),
                                    style: GlobalStyles.boldStyle.copyWith(
                                        fontSize: 20,
                                        color: ColorConstants().blue1MBKE),
                                  ),
                                  AutoSizeText(
                                    _linkReferral,
                                    style: GlobalStyles.boldStyle.copyWith(
                                        color: Colors.blue, fontSize: 16),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.all(10),
                                child: Icon(Icons.arrow_forward_ios_rounded),
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 36, 44, 53),
                                  shape: BoxShape.circle,
                                ),
                              )
                            ],
                          ),
                          decoration: BoxDecoration(
                            color: ColorConstants().blue2MBKE,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    LocaleKeys.did_refer.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants.darkScaffoldBackgroundColor,
                        fontSize: 18,
                        inherit: false,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 10),
                    child: TextFormField(
                      controller: textController,
                      obscureText: false,
                      decoration: InputDecoration(
                        suffixIcon: InkWell(
                          focusColor: Colors.white,
                          onTap: () {
                            widget.referralCustomerBloc.add(NewReferralCustomer(
                                referralCustomer: textController.text));
                          },
                          child: Icon(
                            Icons.arrow_circle_right_rounded,
                            color: ColorConstants().yellow3MBKE,
                          ),
                        ),
                        hintText: LocaleKeys.Enter_link.tr(),
                        hintStyle: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().grey1MBKE,
                            fontFamily: "SanFrancisco",
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: ColorConstants().grey1MBKE,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: ColorConstants().grey1MBKE,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        labelStyle: GlobalStyles.normalStyle.copyWith(
                            color: ColorConstants().grey1MBKE,
                            fontSize: 16,
                            fontWeight: FontWeight.w400),
                        filled: true,
                        fillColor: ColorConstants.white1MBKED,
                      ),
                      style: GlobalStyles.normalStyle.copyWith(
                          fontWeight: FontWeight.w400,
                          color: ColorConstants.darkScaffoldBackgroundColor,
                          fontFamily: "SanFrancisco",
                          fontSize: 16),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    LocaleKeys.How_it_works.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants.darkScaffoldBackgroundColor,
                        fontSize: 18,
                        inherit: false,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 40,
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "1",
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 36, 44, 53),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          LocaleKeys.step_1_refaral.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey1MBKE,
                              fontFamily: "SanFrancisco",
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 40,
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "2",
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 36, 44, 53),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          LocaleKeys.step_2_refaral.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey1MBKE,
                              fontFamily: "SanFrancisco",
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 40,
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Center(
                            child: Text(
                              "3",
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 36, 44, 53),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          LocaleKeys.step_3_refaral.tr(),
                          style: GlobalStyles.normalStyle.copyWith(
                              color: ColorConstants().grey1MBKE,
                              fontFamily: "SanFrancisco",
                              fontSize: 16,
                              fontWeight: FontWeight.w400),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    LocaleKeys.referred_list.tr(),
                    style: GlobalStyles.boldStyle.copyWith(
                        color: ColorConstants.darkScaffoldBackgroundColor,
                        fontSize: 18,
                        inherit: false,
                        fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  widget.referralResponse.retCode == "1"
                      ? Padding(
                          padding: const EdgeInsets.only(top: 25),
                          child: Center(
                            child: Text(
                              LocaleKeys.not_found_data.tr(),
                              style: GlobalStyles.normalStyle.copyWith(
                                  color: ColorConstants
                                      .darkScaffoldBackgroundColor,
                                  fontFamily: "SanFrancisco",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                        )
                      : SizedBox()
                ],
              ),
            ),
          ])),
          SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
            return Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              width: double.infinity,
              height: 70,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage:
                        AssetImage("assets/images/png/referrals.png"),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        children: [
                          AutoSizeText(
                            "${LocaleKeys.account.tr()}: ",
                            style: GlobalStyles.boldStyle
                                .copyWith(color: Colors.white, fontSize: 16),
                          ),
                          AutoSizeText(
                            widget.referralResponse.result![index].customerId ??
                                "",
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().yellow2MBKE,
                                fontSize: 16),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          AutoSizeText(
                            "${LocaleKeys.registration_date.tr()}: ",
                            style: GlobalStyles.boldStyle
                                .copyWith(color: Colors.white, fontSize: 16),
                          ),
                          AutoSizeText(
                            convertDateString(widget
                                .referralResponse.result![index].referralDate!),
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().yellow2MBKE,
                                fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: Icon(Icons.arrow_forward_ios_rounded),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 36, 44, 53),
                      shape: BoxShape.circle,
                    ),
                  )
                ],
              ),
              decoration: BoxDecoration(
                color: ColorConstants().buttonColor,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          },
                  childCount: widget.referralResponse.result == null
                      ? 0
                      : widget.referralResponse.result!.length))
        ],
      ),
    ));
    // return Scaffold(
    //   appBar: AppBar(
    //     elevation: 0,
    //     leading: Icon(
    //       Icons.clear_rounded,
    //       size: 30,
    //     ),
    //     title: AutoSizeText(
    //       "Referrals",
    //       style: GlobalStyles.boldStyle
    //           .copyWith(fontSize: 24, color: ColorConstants.darkScaffoldBackgroundColor),
    //     ),
    //   ),
    //   body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    //     Padding(
    //       padding: const EdgeInsets.only(left: 20, bottom: 20),
    //       child: AutoSizeText(
    //         "Help your friends discover and enjoy the app!",
    //         style: GlobalStyles.normalStyle.copyWith(fontSize: 16),
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
    //       child: Material(
    //         color: Colors.transparent,
    //         elevation: 5,
    //         shape: RoundedRectangleBorder(
    //           borderRadius: BorderRadius.circular(10),
    //         ),
    //         child: Container(
    //           padding: EdgeInsets.all(10),
    //           width: double.infinity,
    //           height: 100,
    //           child: Row(
    //             children: [
    //               CircleAvatar(
    //                 radius: 35,
    //                 backgroundColor: Colors.red,
    //               ),
    //               SizedBox(
    //                 width: 5,
    //               ),
    //               Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //                 children: [
    //                   AutoSizeText(
    //                     "Share my link",
    //                     maxFontSize: 26,
    //                     minFontSize: 22,
    //                     style: GlobalStyles.boldStyle
    //                         .copyWith(color: ColorConstants().black1MBKE),
    //                   ),
    //                   AutoSizeText(
    //                     "http://r.duy.com/d/duydidui",
    //                     maxFontSize: 16,
    //                     minfontSize: 16,
    //                     style:
    //                         GlobalStyles.boldStyle.copyWith(color: Colors.blue),
    //                   ),
    //                 ],
    //               ),
    //               Spacer(),
    //               Container(
    //                 padding: EdgeInsets.all(10),
    //                 child: Icon(Icons.arrow_forward_ios_rounded),
    //                 decoration: BoxDecoration(
    //                   color: Colors.grey,
    //                   shape: BoxShape.circle,
    //                 ),
    //               )
    //             ],
    //           ),
    //           decoration: BoxDecoration(
    //             color: ColorConstants.darkScaffoldBackgroundColor,
    //             borderRadius: BorderRadius.circular(10),
    //           ),
    //         ),
    //       ),
    //     ),
    //   ]),
    // );
  }
}
