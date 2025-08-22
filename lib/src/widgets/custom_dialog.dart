import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:shared/modules/advertising/bloc/advertising/advertising_bloc.dart';
import 'package:shared/modules/advertising/bloc/advertising/advertising_event.dart';
import 'package:shared/modules/advertising/bloc/advertising/advertising_state.dart';
import 'package:shared/modules/advertising/bloc/advertising_bloc_controller.dart';
import 'package:shared/modules/advertising/models/advertising_model.dart';

// ignore: camel_case_types
class CustomDialogUtils {
  static void banerDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AdvertisingDialog();
        });
  }

  static void customDialog(
      BuildContext context, String title, String content, Function()? conform) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          AuthenticationBloc authenticationBloc;
          return AlertDialog(
            backgroundColor: ColorConstants().black3MBKE,
            title: Text(
              title,
              textAlign: TextAlign.center,
              overflow: TextOverflow.clip,
              style: GlobalStyles.boldStyle.copyWith(
                fontSize: 16,
                color: ColorConstants().white1MBKE,
              ),
            ),
            content: Text(
              content,
              textAlign: TextAlign.center,
              overflow: TextOverflow.clip,
              style: GlobalStyles.boldStyle.copyWith(
                  fontSize: 14,
                  color: ColorConstants().white1MBKE,
                  fontWeight: FontWeight.w300),
            ),
            actions: <Widget>[
              Center(
                child: InkWell(
                  onTap: conform == null
                      ? () {
                          print("object2");
                          authenticationBloc =
                              AuthenticationBlocController().authenticationBloc;
                          authenticationBloc.add(AuthenticationLogOut());
                          Navigator.pushNamedAndRemoveUntil(context, '/auth',
                              (Route<dynamic> route) => false);
                        }
                      : conform,
                  child: Text(
                    'Huỷ',
                    style: GlobalStyles.boldStyle.copyWith(
                      fontSize: 14,
                      color: ColorConstants().white1MBKE,
                    ),
                  ),
                ),
              ),
            ],
          );
        });
  }

  Future<void> customBackGroundDialog(BuildContext context, Widget content,
      String textTitle, Widget actions, Function(String pin)? ontap) async {
    TextEditingController textEditingController = new TextEditingController();
    return showDialog<void>(
        context: context,
        useSafeArea: false,
        // barrierDismissible: false, // user must tap button!
        builder: (BuildContext context) {
          return Container(
            margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
            child: AlertDialog(
              insetPadding: EdgeInsets.zero,
              titlePadding: EdgeInsets.zero,
              contentPadding: EdgeInsets.zero,
              backgroundColor: Color(0xFF171E26),
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              title: Container(
                color: ColorConstants.grey1MBKED.withOpacity(0.2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        textTitle,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().yellow2MBKE, fontSize: 16),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              content: SizedBox(
                height: GetSize().getHeight(context) * 1 / 4,
                width: GetSize().getWidth(context),
                child: Padding(
                    padding:
                        const EdgeInsets.only(left: 30, right: 30, top: 10),
                    child: content),
              ),
              actions: <Widget>[
                actions
                // Row(
                //   children: [
                //     Expanded(
                //       child: Padding(
                //           padding: const EdgeInsets.only(left: 30, right: 30),
                //           child: InkWell(
                //             onTap: () {
                //               Navigator.pop(context);
                //             },
                //             child: Container(
                //               // width: double.infinity,
                //               height: 40,
                //               child: Center(
                //                   child: Text("Quay lại",
                //                       style: GlobalStyles.boldStyle.copyWith(
                //                           color: ColorConstants().black1MBKE))),
                //               decoration: BoxDecoration(
                //                 color: ColorConstants().grey7MBKE.withOpacity(1),
                //                 borderRadius: BorderRadius.circular(5),
                //               ),
                //             ),
                //           )),
                //     ),
                //     Expanded(
                //       child: Padding(
                //           padding: const EdgeInsets.only(left: 30, right: 30),
                //           child: InkWell(
                //             onTap: () {
                //               ontap!(textEditingController.text);
                //             },
                //             child: Container(
                //               // width: double.infinity,
                //               height: 40,
                //               child: Center(
                //                   child: Text("Mua",
                //                       style: GlobalStyles.boldStyle.copyWith(
                //                           color: ColorConstants().white1MBKE))),
                //               decoration: BoxDecoration(
                //                 color: ColorConstants().green2MBKE.withOpacity(1),
                //                 borderRadius: BorderRadius.circular(5),
                //               ),
                //             ),
                //           )),
                //     ),
                //   ],
                // ),
              ],
            ),
          );
        });
  }
}

class AdvertisingDialog extends StatefulWidget {
  const AdvertisingDialog({super.key});

  @override
  State<AdvertisingDialog> createState() => _AdvertisingDialogState();
}

class _AdvertisingDialogState extends State<AdvertisingDialog> {
  late AdvertisingBloc advertisingBloc;
  @override
  void initState() {
    // TODO: implement initState
    advertisingBloc = AdvertisingBlocController().advertisingBloc!;
    advertisingBloc.add(GetAdvertising());
    super.initState();
  }

  ImageProvider<Object> getImage(AdvertisingItem? advertisingItem) {
    if (advertisingItem != null) {
      if (advertisingItem.advImgUrl != null ||
          advertisingItem.advImgUrl != "") {
        return Image.network(advertisingItem.advImgUrl!).image;
      } else {
        return Image.asset(
          'assets/images/png/showDialog.png',
        ).image;
      }
    } else {
      return Image.asset(
        'assets/images/png/showDialog.png',
      ).image;
    }
  }

  AdvertisingItem? _advertisingItem;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocListener<AdvertisingBloc, AdvertisingState>(
        bloc: advertisingBloc,
        listener: (BuildContext context, AdvertisingState state) {
          if (state is AdvertisingGetDone) {
            print("ssssss" + state.toString());
            _advertisingItem = state.advertisingModelResponse.result;
          }
          if (state is AdvertisingError) {
            ShowToarCustom().showError(
                state.message != null ? state.message! : state.code!);
            Navigator.pop(context);
          }
          if (state is RemoveAdvertisingByDevicedDone) {
            print("ssssss");
            Navigator.pop(context);
          }
        },
        child: Center(
          child: Container(
            height: GetSize().getHeight(context) * 1.3 / 3,
            width: GetSize().getWidth(context) - 50,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.fill, image: getImage(_advertisingItem)),
            ),
            margin: EdgeInsets.fromLTRB(25.0, 0, 25.0, 0),
            child: Container(
              margin: EdgeInsets.only(bottom: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text("X",
                          style: GlobalStyles.boldStyle.copyWith(
                              color: ColorConstants().white1MBKE,
                              fontSize: 20)),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InkWell(
                        onTap: () {
                          advertisingBloc.add(RemoveAdvertisingByDeviced());
                        },
                        child: Container(
                          height: 35, alignment: Alignment.center,
                          width: (GetSize().getWidth(context) - 50) / 3,
                          // ignore: sort_child_properties_last
                          child: Text(
                            'Không nhắc lại',
                            style: GlobalStyles.boldStyle.copyWith(
                                decoration: TextDecoration.none,
                                fontSize: 12,
                                color: ColorConstants().black4MBKE),
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFCCCCCC),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                      Container(
                        width: (GetSize().getWidth(context) - 50) / 3,
                        height: 35,
                        alignment: Alignment.center,
                        // ignore: sort_child_properties_last
                        child: Text(
                          'Xem thêm',
                          style: GlobalStyles.boldStyle.copyWith(
                              decoration: TextDecoration.none,
                              fontSize: 12,
                              color: ColorConstants().black4MBKE),
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstants().yellow2MBKE,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
