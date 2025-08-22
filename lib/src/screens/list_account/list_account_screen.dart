import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/widgets/custom_dialog.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/sub_account/bloc/default_account/default_account_bloc_public.dart';
import 'package:shared/modules/sub_account/bloc/sub_account/sub_account_bloc_public.dart';
import 'package:shared/modules/sub_account/model/sub_account_model.dart';

class ListAccountScreen extends StatefulWidget {
  const ListAccountScreen({super.key});

  @override
  State<ListAccountScreen> createState() => _ListAccountScreenState();
}

class _ListAccountScreenState extends State<ListAccountScreen> {
  int select = 0;
  String backupID = selectAccout;
  late SubAccountBloc subAccountBloc;
  late DefaultAccountBloc defautAccountBloc;
  final AuthenticationBloc authenticationBloc =
      AuthenticationBlocController().authenticationBloc;
  String name = "-";
  String ID = "-";
  @override
  void initState() {
    // TODO: implement initState
    subAccountBloc = SubAccountController().subAccountBloc;
    defautAccountBloc = SubAccountController().defautAccountBloc;
    // getListAccout();
    subAccountBloc.add(GetSubAccount());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SubAccountBloc, SubAccountState>(
      bloc: subAccountBloc,
      listener: (context, state) {
        // ShowToarCustom().showError("hết hạn đăng nhập");
        if (state is SubAccountExpiredSessionId) {
          CustomDialogUtils.customDialog(
              context, "Error", getCodeECS(int.parse(state.code)), () {
            print("object1");
            AuthenticationBloc authenticationBloc =
                AuthenticationBlocController().authenticationBloc;
            authenticationBloc.add(AuthenticationLogOut());
            Navigator.pushNamedAndRemoveUntil(
                context, '/auth', (route) => false);
          });
        }
      },
      child: BlocBuilder<SubAccountBloc, SubAccountState>(
          bloc: subAccountBloc,
          builder: (BuildContext context, SubAccountState state) {
            if (state is SubAccountGetDone) {
              defautAccountBloc.add(GetDefaultAccount());
              return Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      size: 20,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  title: Text(
                    LocaleKeys.accountList.tr(),
                    style: GlobalStyles.normalStyle.copyWith(
                        color: ColorConstants().white1MBKE, fontSize: 18),
                  ),
                ),
                body: BlocListener<AuthenticationBloc, AuthenticationState>(
                  bloc: authenticationBloc,
                  listener: (BuildContext context, AuthenticationState state1) {
                    // if (state1 is ExpiredSessionID) {
                    //   ShowToarCustom().showError("Hết hạn đăng nhập");
                    //   authenticationBloc.add(UserLogOut());
                    //   Navigator.pushNamedAndRemoveUntil(
                    //       context, '/auth', (route) => false);
                    // }
                    if (state1 is AuthenticationError) {
                      if (state1.retcode == null) {
                        showErrorDialog(
                            context, getCodeECS(int.parse(state1.message!)),
                            () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        });
                      } else {
                        showErrorDialog(
                            context, getCodeECS(int.parse(state1.retcode!)),
                            () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        });
                      }
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child:
                        BlocListener<DefaultAccountBloc, DefaultAccountState>(
                      bloc: defautAccountBloc,
                      listener: (BuildContext context,
                          DefaultAccountState defaultAccountState) {
                        print("defaultAccountState: " +
                            defaultAccountState.toString());
                        if (defaultAccountState is DefaultAccountInitial) {
                          defautAccountBloc.add(GetDefaultAccount());
                        }
                        if (defaultAccountState is SetDefaultAccountDone) {
                          ShowToarCustom()
                              .showDone("Đã chuyển tài khoản mặc định");
                          defautAccountBloc.emit(DefaultAccountInitial());
                        }
                        if (defaultAccountState is DefaultAccountError) {
                          if (defaultAccountState.message != null) {
                            ShowToarCustom()
                                .showError(defaultAccountState.message!);
                          } else {
                            selectAccout = backupID;
                            ShowToarCustom().showError(
                              "Error: " +
                                  getCodeECS(
                                    int.parse(
                                      defaultAccountState.retCode!,
                                    ),
                                  ),
                            );
                          }
                          defautAccountBloc.emit(DefaultAccountInitial());
                        }
                        if (defaultAccountState is GetDefaultAccountDone) {
                          print("defaultAccountState: " +
                              defaultAccountState.defaultAccount);
                          setState(() {
                            selectAccout = defaultAccountState.defaultAccount;
                          });

                          // defautAccountBloc.emit(DefaultAccountInitial());
                        }
                      },
                      child: CustomScrollView(slivers: [
                        SliverList(
                          delegate: SliverChildListDelegate([
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  LocaleKeys.welcome.tr() + " ",
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontSize: 14,
                                      color: ColorConstants().grey1MBKE),
                                ),
                                Text(
                                  state.resolutiones.result![0].customerName ??
                                      "-",
                                  style: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().yellow1MBKE,
                                      fontSize: 14),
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
                                  "${LocaleKeys.customerID.tr()}: ",
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontSize: 14,
                                      color: ColorConstants().grey1MBKE),
                                ),
                                Text(
                                  state.accountNo ?? "-",
                                  style: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().yellow1MBKE,
                                      fontSize: 14),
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
                                  "${LocaleKeys.defaultAccount.tr()}: ",
                                  style: GlobalStyles.boldStyle.copyWith(
                                      fontSize: 14,
                                      color: ColorConstants().grey1MBKE),
                                ),
                                Text(
                                  selectAccout,
                                  style: GlobalStyles.boldStyle.copyWith(
                                      color: ColorConstants().yellow1MBKE,
                                      fontSize: 14),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 15,
                            ),
                          ]),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                              childCount: state.resolutiones.result!.length,
                              (context, index) {
                            List<SubAccountItem> listSubAccountItem =
                                state.resolutiones.result!;
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    backupID = selectAccout;
                                    setState(() {
                                      select = index;
                                    });
                                    selectAccout =
                                        listSubAccountItem[index].accountNo!;
                                    defautAccountBloc.add(SetDefaultAccount(
                                        state.resolutiones.result![index]
                                            .accountNo!));
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: selectAccout ==
                                              listSubAccountItem[index]
                                                  .accountNo
                                          ? ColorConstants().yellow2MBKE
                                          : ColorConstants().white1MBKE,
                                      borderRadius: BorderRadius.circular(15),
                                      shape: BoxShape.rectangle,
                                    ),
                                    child: ListTile(
                                        title: Text(
                                          state.resolutiones.result![index]
                                                  .accountNo ??
                                              "-",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  color: Colors.black,
                                                  fontSize: 18),
                                        ),
                                        subtitle: Text(
                                          state.resolutiones.result![index]
                                                  .customerName ??
                                              "-",
                                          style: GlobalStyles.normalStyle
                                              .copyWith(
                                                  color: Colors.black,
                                                  fontSize: 14,
                                                  fontWeight:
                                                      FontWeight.normal),
                                        ),
                                        trailing: selectAccout ==
                                                listSubAccountItem[index]
                                                    .accountNo
                                            ? Icon(
                                                Icons.check_rounded,
                                                color: Colors.white,
                                                size: 24,
                                              )
                                            : null),
                                  ),
                                ),
                                SizedBox(
                                  height: 15,
                                )
                              ],
                            );
                          }),
                        )
                      ]),
                    ),
                  ),
                ),
              );
            } else {
              return Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      size: 20,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                body: Padding(
                  padding: EdgeInsets.all(20),
                  child: CustomScrollView(slivers: [
                    SliverList(
                      delegate: SliverChildListDelegate([
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "${LocaleKeys.welcome.tr()} ",
                              style: GlobalStyles.boldStyle.copyWith(
                                  fontSize: 14,
                                  color: ColorConstants().grey1MBKE),
                            ),
                            Text(
                              'Bui Thị Ngọc Sương',
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().yellow1MBKE,
                                  fontSize: 14),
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
                              "${LocaleKeys.customerID.tr()}: ",
                              style: GlobalStyles.boldStyle.copyWith(
                                  fontSize: 14,
                                  color: ColorConstants().grey1MBKE),
                            ),
                            Text(
                              'Bui Thị Ngọc Sương',
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().yellow1MBKE,
                                  fontSize: 14),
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
                              "${LocaleKeys.defaultAccount.tr()}: ",
                              style: GlobalStyles.boldStyle.copyWith(
                                  fontSize: 14,
                                  color: ColorConstants().grey1MBKE),
                            ),
                            Text(
                              'Bui Thị Ngọc Sương',
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().yellow1MBKE,
                                  fontSize: 14),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 15,
                        ),
                      ]),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(childCount: 0,
                          (context, index) {
                        List<SubAccountItem> listSubAccountItem = [];
                        return Column(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  select = index;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: selectAccout ==
                                          listSubAccountItem[index].accountNo
                                      ? ColorConstants().yellow2MBKE
                                      : ColorConstants().white1MBKE,
                                  borderRadius: BorderRadius.circular(15),
                                  shape: BoxShape.rectangle,
                                ),
                                child: ListTile(
                                    title: Text(
                                      "-",
                                      style: GlobalStyles.normalStyle.copyWith(
                                          color: Colors.black, fontSize: 18),
                                    ),
                                    subtitle: Text(
                                      "-",
                                      style: GlobalStyles.normalStyle.copyWith(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontWeight: FontWeight.normal),
                                    ),
                                    trailing: selectAccout ==
                                            listSubAccountItem[index].accountNo
                                        ? Icon(
                                            Icons.check_rounded,
                                            color: Colors.white,
                                            size: 24,
                                          )
                                        : null),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            )
                          ],
                        );
                      }),
                    )
                  ]),
                ),
              );
            }
          }),
    );
  }
}
