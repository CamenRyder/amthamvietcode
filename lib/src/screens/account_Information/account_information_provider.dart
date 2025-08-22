import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/account_Information/widget/select_bank_account.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/constants.dart';
import 'package:msvn/src/widgets/dialog_time.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/bank_account/model/bank_account_model.dart';
import 'package:shared/modules/user_information/bloc/user_information/user_information_bloc_public.dart';
import 'package:shared/modules/user_information/models/user_information_model.dart';
import 'widget/custom_dialog.dart';
import 'widget/dialog_chose_date.dart';

class AccoutInformationProvider extends StatefulWidget {
  bool isSetting;
  AccoutInformationProvider({super.key, required this.isSetting});

  @override
  State<AccoutInformationProvider> createState() =>
      _AccoutInformationProviderState();
}

class _AccoutInformationProviderState extends State<AccoutInformationProvider> {
  late UserInformationBloc userInformationBloc;
  late BankAccountBloc bankAccountBloc;
  List<PullDownMenuEntry> itemBank = [];
  List<BankAccountItem> listBankAccount = [];
  int selectTop = 0;

  bool iShow = false;
  Future<void> getImageCamera() async {
    // try {
    final XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      // maxWidth: maxWidth,
      // maxHeight: maxHeight,
      // imageQuality: quality,
    );
    ;
    if (pickedFile == null) {
      return;
    }
    final imageTemporaty = File(pickedFile.path);
    setState(() {
      avatar = imageTemporaty;
    });
    // } catch (e) {
    //   print(e.toString());
    // }
  }

  Future<void> getImage() async {
    // try {
    final XFile? pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      // maxWidth: maxWidth,
      // maxHeight: maxHeight,
      // imageQuality: quality,
    );
    ;
    if (pickedFile == null) {
      return;
    }
    final imageTemporaty = File(pickedFile.path);
    setState(() {
      avatar = imageTemporaty;
    });
    // } catch (e) {
    //   print(e.toString());
    // }
  }

  @override
  void initState() {
    // TODO: implement initState
    userInformationBloc = UserInformationController().userInformationBloc;
    bankAccountBloc = BankAccountController().bankAccountBloc;
    userInformationBloc.add(GetUserInformation(isBVSC: false));
    bankAccountBloc.add(SubBankAccount(accountNo: selectAccout));
    super.initState();
  }

  UserInformationItem? userInformation;
  @override
  Widget build(BuildContext context) {
    return BlocListener<UserInformationBloc, UserInformationState>(
      bloc: userInformationBloc,
      listener: (context, state) {
        print("UserInformationState: " + state.toString());
        if (state is UserInformationGetDone) {
          setState(() {
            userInformation = state.resolutiones.result;
          });
        }
        if (state is UserInformationError) {
          // if (state.retcode == null) {
          //   showErrorDialog(context, state.message!, () {
          //     Navigator.pop(context);
          //   });
          // } else {
          //   showErrorDialog(context, getCodeECS(int.parse(state.retcode!)), () {
          //     Navigator.pop(context);
          //   });
          // }

          if (state.retcode == null) {
            if (state.retcode == "37") {
            } else {
              showErrorAlertBVSC(
                  context, "SubAccountBloc: " + state.message!, null, () {});
            }
          } else {
            showErrorAlertBVSC(
                context,
                getCodeECS(
                  int.parse(state.retcode!),
                ),
                state.retcode, () {
              if (state.retcode! == "9" ||
                  state.retcode! == "1038" ||
                  state.retcode! == "30" ||
                  state.retcode! == "37") {
                AuthenticationBloc authenticationBloc =
                    AuthenticationBlocController().authenticationBloc;
                authenticationBloc.add(AuthenticationLogOut());
                Future.delayed(const Duration(milliseconds: 50), () {
                  Navigator.pushNamedAndRemoveUntil(
                      context, '/auth', (route) => false);
                });
              }
            });
          }
        }
        if (state is UserInformationGetValidateAuthenDone) {
          Navigator.pop(context);
          showDialogInputPin(
              context: context,
              onTap: (pinCode) {
                _userInformationUpdateData(pinCode, state.content!, state.type!,
                    state.oldInfo!, state.sendOTPType!);
              },
              onRefect: () {
                _sendConfirmationCode(
                    content: state.content!,
                    isDate: false,
                    oldInfo: state.oldInfo!,
                    type: state.type!,
                    sendOTPType: state.sendOTPType!);
              });
          userInformationBloc.emit(UserInformationInitial());
        }
        if (state is UserInformationUpdateDataDone) {
          Navigator.pop(context);
          showDoneDialog(context, () {
            userInformationBloc.add(GetUserInformation(isBVSC: false));
            Navigator.pop(context);
          });
        }
        // if (state is UserInformationExpiredSessionId) {
        //   AuthenticationBloc authenticationBloc =
        //       AuthenticationBlocController().authenticationBloc;
        //   ShowToarCustom().showError("Hết hạn đăng nhập");
        //   authenticationBloc.add(UserLogOut());
        //   Navigator.pushNamedAndRemoveUntil(context, '/auth', (route) => false);
        // }
        // if (state is CancelUserInformationDone) {
        //   ShowToarCustom().showDone("Đã gửi lệnh huỷ");
        //   userInformationBloc
        //       .add(GetToDayBookOrder(accountNo: subAccoutList[0].accountNo!));
        //   Navigator.pop(context);
        // }
        // if (state is CancelUserInformationError) {
        //   ShowToarCustom()
        //       .showError("Error: " + getCodeECS(int.parse(state.message)));
        //   userInformationBloc
        //       .add(GetToDayBookOrder(accountNo: subAccoutList[0].accountNo!));
        // }
        // if (state is GetUserInformationError) {
        //   try {
        //     ShowToarCustom().showError(
        //         "Error: " + getCodeECS(int.parse(state.message)));
        //   } catch (e) {
        //     ShowToarCustom().showError("Error: " + state.message);
        //   }
        // }
      },
      child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            shadowColor: Colors.transparent,
            leading: InkWell(
              onTap: () {
                Navigator.pop(context);
                // if (widget.isSetting) {
                //   Navigator.pushAndRemoveUntil(
                //       context,
                //       MaterialPageRoute(
                //           builder: (context) => NavigatorScreen(
                //                 selectIndex: 4,
                //                 tabIndex: 0,
                //             )),
                //       (route) => false);
                // } else {
                //   Navigator.pushNamedAndRemoveUntil(
                //       context, '/home', arguments: [0, 0], (route) => false);
                // }
              },
              child: Icon(
                Icons.arrow_back_ios,
                size: bigSize,
                color: ColorConstants().yellow1MBKE,
              ),
            ),
            title: AutoSizeText(
              maxFontSize: 20,
              minFontSize: 18,
              LocaleKeys.accountInformation.tr(),
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.all(20),
            child: ListView(
              children: [
                Container(
                  width: 200,
                  height: 200,
                  child: InkWell(onTap: () {
                    showModalBottomSheet<void>(
                        backgroundColor: Colors.transparent,
                        context: context,
                        builder: (BuildContext context) {
                          return Container(
                            margin: EdgeInsets.all(20),
                            height: 170,
                            color: ColorConstants().transparentMBKE,
                            child: Center(
                              child: Column(
                                children: <Widget>[
                                  InkWell(
                                    onTap: getImage,
                                    child: Container(
                                      width: double.infinity,
                                      height: 50,
                                      child: Center(
                                        child: Text(
                                          "Chọn từ bộ sưu tập ảnh",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontSize: normalSize,
                                                  fontWeight: FontWeight.w400,
                                                  color: ColorConstants()
                                                      .yellow2MBKE),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorConstants
                                            .darkScaffoldBackgroundColor,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(0),
                                          bottomRight: Radius.circular(0),
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    height: 1,
                                    color: ColorConstants().white1MBKE,
                                  ),
                                  InkWell(
                                    onTap: getImageCamera,
                                    child: Container(
                                      width: double.infinity,
                                      height: 50,
                                      child: Center(
                                        child: Text(
                                          "Chụp ảnh",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: normalSize,
                                                  color: ColorConstants()
                                                      .yellow2MBKE),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorConstants
                                            .darkScaffoldBackgroundColor,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                          topLeft: Radius.circular(0),
                                          topRight: Radius.circular(0),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                      child: Container(
                                    color: Colors.transparent,
                                  )),
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 50,
                                      child: Center(
                                        child: Text(
                                          "Huỷ",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: normalSize,
                                                  color: ColorConstants()
                                                      .yellow2MBKE),
                                        ),
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorConstants
                                            .darkScaffoldBackgroundColor,
                                        borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                  }),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: avatar == null
                          ? Image.network(
                              'https://w7.pngwing.com/pngs/340/946/png-transparent-avatar-user-computer-icons-software-developer-avatar-child-face-heroes-thumbnail.png',
                            ).image
                          : FileImage(
                              avatar!,
                            ),
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.fullName.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      userInformation == null
                          ? "-"
                          : userInformation!.userName ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.account_Number.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      userInformation == null
                          ? "-"
                          : userInformation!.customerNo ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.defaultAccount.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text(
                      LocaleKeys.identity_Card.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Spacer(),
                    Text(
                      userInformation == null
                          ? "-"
                          : userInformation!.cardID ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    InkWell(
                      onTap: () {
                        showMyDialog(
                            context: context,
                            type: LocaleKeys.identity_Card.tr(),
                            newType: LocaleKeys.new_identity_card.tr(),
                            hint: LocaleKeys.new_identity_card.tr(),
                            initValue: userInformation == null
                                ? "-"
                                : userInformation!.phone ?? "-",
                            onTap: (content, value) {
                              _sendConfirmationCode(
                                  content: content,
                                  type: 4,
                                  isDate: false,
                                  oldInfo: userInformation!.phone!,
                                  sendOTPType: value);
                            });
                      },
                      child: SvgPicture.asset("assets/images/svg/pen_icon.svg",
                          height: 14, color: ColorConstants.yellow2MBKED),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text(
                      LocaleKeys.dateIssue.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        showDialogCalendar(context, (value) {
                          print("object");
                        }, (date, value) {
                          _sendConfirmationCode(
                              content: convertDateTimetoString(date),
                              type: 4,
                              isDate: true,
                              oldInfo: convertDateTimetoString(
                                  convertStringtoDateTime(
                                      userInformation!.cardIssue!)!),
                              sendOTPType: value);
                        },
                            convertStringtoDateTime(
                                userInformation!.cardIssue!)!);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            userInformation == null
                                ? "-"
                                : convertDateDateTime(convertStringtoDateTime(
                                    userInformation!.cardIssue!)),
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Icon(
                            Icons.calendar_month,
                            color: ColorConstants().mainColor,
                            size: titleSize,
                          )
                        ],
                      ),
                    ),
                  ],
                ),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text(
                //       "Full name",
                //       style: GlobalStyles.boldStyle.copyWith(
                //           fontSize: 14, color: ColorConstants().grey1MBKE),
                //     ),
                //     Text(
                //       'Bui Thị Ngọc Sương',
                //       style: GlobalStyles.boldStyle.copyWith(
                //           color: ColorConstants().white1MBKE, fontSize: 14),
                //     )
                //   ],
                // ),

                SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text(
                      LocaleKeys.placeIssue.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Spacer(),
                    Text(
                      userInformation == null
                          ? "-"
                          : userInformation!.placeIssue ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    InkWell(
                      onTap: () {
                        showMyDialog(
                            context: context,
                            type: LocaleKeys.placeIssue.tr(),
                            newType: LocaleKeys.placeIssue_new.tr(),
                            hint: LocaleKeys.placeIssue_new.tr(),
                            initValue: userInformation == null
                                ? "-"
                                : userInformation!.phone ?? "-",
                            onTap: (content, value) {
                              _sendConfirmationCode(
                                  content: content,
                                  type: 4,
                                  isDate: false,
                                  oldInfo: userInformation!.phone!,
                                  sendOTPType: value);
                            });
                      },
                      child: SvgPicture.asset("assets/images/svg/pen_icon.svg",
                          height: 14, color: ColorConstants.yellow2MBKED),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.contactAddress.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: GetSize().getWidth(context) / 2,
                          child: Text(
                            userInformation == null
                                ? "-"
                                : userInformation!.address ?? "-",
                            overflow: TextOverflow.ellipsis,
                            style: GlobalStyles.boldStyle.copyWith(
                                color: ColorConstants().white1MBKE,
                                fontSize: 14),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        InkWell(
                          onTap: () {
                            showMyDialog(
                                context: context,
                                type: LocaleKeys.current_adress.tr(),
                                newType: LocaleKeys.new_adress.tr(),
                                hint: LocaleKeys.new_adress.tr(),
                                initValue: userInformation == null
                                    ? "-"
                                    : userInformation!.address ?? "-",
                                onTap: (content, value) {
                                  _sendConfirmationCode(
                                      content: content,
                                      type: 1,
                                      isDate: false,
                                      oldInfo: userInformation!.address!,
                                      sendOTPType: value);
                                });
                          },
                          child: SvgPicture.asset(
                              "assets/images/svg/pen_icon.svg",
                              height: 14,
                              color: ColorConstants.yellow2MBKED),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.phone.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Row(
                      children: [
                        Text(
                          userInformation == null
                              ? "-"
                              : userInformation!.phone ?? "-",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE, fontSize: 14),
                        ),
                        // SizedBox(
                        //   width: 5,
                        // ),
                        // InkWell(
                        //   onTap: () {
                        //     showMyDialog(
                        //         context: context,
                        //         type: LocaleKeys.phone.tr(),
                        //         hint: LocaleKeys.new_phone.tr(),
                        //         initValue: userInformation == null
                        //             ? "-"
                        //             : userInformation!.phone ?? "-",
                        //         onTap: (content) {
                        //           _sendConfirmationCode(
                        //               content: content,
                        //               type: 4,
                        //               oldInfo: userInformation!.phone!);
                        //         });
                        //   },
                        //   child: SvgPicture.asset(
                        //       "assets/images/svg/pen_icon.svg",
                        //       height: 14,
                        //       color: ColorConstants.yellow2MBKED),
                        // )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Email",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Row(
                      children: [
                        Text(
                          userInformation == null
                              ? "-"
                              : userInformation!.email ?? "-",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE, fontSize: 14),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        InkWell(
                          onTap: () {
                            showMyDialog(
                                context: context,
                                type: LocaleKeys.current_email.tr(),
                                newType: LocaleKeys.new_phone.tr(),
                                hint: LocaleKeys.new_phone.tr(),
                                initValue: userInformation == null
                                    ? "-"
                                    : userInformation!.email ?? "-",
                                onTap: (content, value) {
                                  _sendConfirmationCode(
                                      content: content,
                                      type: 4,
                                      oldInfo: userInformation!.email!,
                                      isDate: false,
                                      sendOTPType: value);
                                });
                          },
                          child: SvgPicture.asset(
                              "assets/images/svg/pen_icon.svg",
                              height: 14,
                              color: ColorConstants.yellow2MBKED),
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.branchName.tr(),
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      userInformation == null
                          ? "-"
                          : userInformation!.branchName ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: (GetSize().getWidth(context) - 20) / 2,
                      child: Text(
                        LocaleKeys.broker_AccountMangement.tr(),
                        style: GlobalStyles.boldStyle.copyWith(
                            fontSize: 14, color: ColorConstants().grey1MBKE),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        userInformation == null
                            ? "-"
                            : userInformation!.mktName ?? "-",
                        textAlign: TextAlign.end,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 15,
                ),
                AutoSizeText(
                  LocaleKeys.Bank_Account.tr(),
                  maxFontSize: 24,
                  minFontSize: 18,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 15,
                ),
                SelectBankAccountNo()
              ],
            ),
          )),
    );
  }

  _sendConfirmationCode(
      {required String content,
      required int type,
      required String oldInfo,
      required int sendOTPType,
      required bool isDate}) {
    userInformationBloc.add(UserInformationGetValidateAuthen(
        accountNo: "",
        content: content,
        type: type,
        oldInfo: oldInfo,
        sendOTPType: sendOTPType));
  }

  _userInformationUpdateData(String pinToken, String content, int type,
      String oldInfo, int sendOTPType) {
    // userInformationBloc.emit(UserInformationUpdateDataDone());
    userInformationBloc.add(UserInformationUpdateData(
        accountNo: "",
        pinToken: pinToken,
        content: content,
        type: type,
        oldInfo: oldInfo,
        sendOTPType: sendOTPType));
  }
}
