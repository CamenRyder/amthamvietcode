import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

import 'package:shared/modules/sub_account/model/sub_account_model.dart';

Future<void> showMyDialog(
    BuildContext context,
    SubAccountItem subAccountItem,
    String idStock,
    double price,
    double vol,
    Function(String pin)? ontap) async {
  TextEditingController textEditingController = new TextEditingController();
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return OrderConfirmation(
        idStock: idStock,
        price: price,
        vol: vol,
        subAccountItem: subAccountItem,
        ontap: ontap,
        textEditingController: textEditingController,
      );
    },
  );
}

enum SingingCharacter { email, sms }

class OrderConfirmation extends StatefulWidget {
  SubAccountItem subAccountItem;
  String idStock;
  double price;
  double vol;
  Function(String pin)? ontap;
  TextEditingController textEditingController;
  OrderConfirmation(
      {super.key,
      required this.idStock,
      required this.price,
      required this.vol,
      required this.subAccountItem,
      required this.ontap,
      required this.textEditingController});

  @override
  State<OrderConfirmation> createState() => _OrderConfirmationState();
}

class _OrderConfirmationState extends State<OrderConfirmation> {
  @override
  Widget build(BuildContext context) {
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
                  "Order conformation",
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
        content: Container(
          height: GetSize().getHeight(context) * 1 / 4,
          // width: GetSize().getWidth(context),
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tài khoản",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      widget.subAccountItem.accountNo ?? "-",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                // SizedBox(
                //   height: 8,
                // ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tên khách hàng",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Expanded(
                      child: Text(
                        widget.subAccountItem.customerName ?? "-",
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.end,
                        style: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().white1MBKE, fontSize: 14),
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Loại lệnh",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      "LO",
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Mã CK",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      widget.idStock,
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Giá (x1000)",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      widget.price.toString(),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Khối lượng",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      widget.vol.toString(),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tổng giá trị",
                      style: GlobalStyles.boldStyle.copyWith(
                          fontSize: 14, color: ColorConstants().grey1MBKE),
                    ),
                    Text(
                      nf.format((widget.price * widget.vol * 1000)),
                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                width: GetSize().getWidth(context) / 3,
                child: Text(
                  "Enter PIN",
                  style: GlobalStyles.boldStyle
                      .copyWith(fontSize: 14, color: Colors.white),
                ),
              ),
              Expanded(
                child: SizedBox(
                  // width: GetSize().getWidth(context) / 2,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 15, 0, 15),
                    child: TextFormField(
                      controller: widget.textEditingController,
                      // autofocus: true,
                      obscureText: false,
                      // textAlign: TextAlign.end,
                      decoration: InputDecoration(
                        isCollapsed: true,
                        contentPadding: EdgeInsets.all(10),
                        hintText: 'New ',
                        labelStyle: GlobalStyles.normalStyle,
                        hintStyle: GlobalStyles.boldStyle.copyWith(
                            color: ColorConstants().grey1MBKE, fontSize: 12),
                        enabledBorder: OutlineInputBorder(
                          gapPadding: 0,
                          borderSide: BorderSide(
                            color: Color(0xFF2A303A),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          gapPadding: 0,
                          borderSide: BorderSide(
                            color: Color(0xFF2A303A),
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        // errorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // focusedErrorBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color: Color(0x00000000),
                        //     width: 2,
                        //   ),
                        //   borderRadius: BorderRadius.circular(2),
                        // ),
                        // // filled: true,
                      ),

                      style: GlobalStyles.boldStyle.copyWith(
                          color: ColorConstants().white1MBKE, fontSize: 14),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        // width: double.infinity,
                        height: 40,
                        child: Center(
                            child: Text("Quay lại",
                                style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().black1MBKE))),
                        decoration: BoxDecoration(
                          color: ColorConstants().grey7MBKE.withOpacity(1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    )),
              ),
              Expanded(
                child: Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: InkWell(
                      onTap: () {
                        widget.ontap!(widget.textEditingController.text);
                      },
                      child: Container(
                        // width: double.infinity,
                        height: 40,
                        child: Center(
                            child: Text("Mua",
                                style: GlobalStyles.boldStyle.copyWith(
                                    color: ColorConstants().white1MBKE))),
                        decoration: BoxDecoration(
                          color: ColorConstants().green2MBKE.withOpacity(1),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// class MyStatefulWidget extends StatefulWidget {
//   const MyStatefulWidget({super.key});

//   @override
//   State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
// }

// class _MyStatefulWidgetState extends State<MyStatefulWidget> {
//   SingingCharacter? _character = SingingCharacter.email;

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: <Widget>[
//         Expanded(
//           child: AutoSizeText("Get verification code via",
//               minFontSize: 12,
//               maxFontSize: 14,
//               style: GlobalStyles.boldStyle
//                   .copyWith(color: ColorConstants().grey1MBKE)),
//         ),
//         Expanded(
//           child: Row(
//             children: [
//               Radio<SingingCharacter>(
//                 activeColor: ColorConstants().yellow2MBKE,
//                 value: SingingCharacter.sms,
//                 groupValue: _character,
//                 onChanged: (SingingCharacter? value) {
//                   setState(() {
//                     _character = value;
//                   });
//                 },
//               ),
//               AutoSizeText('SMS',
//                   minFontSize: 12,
//                   maxFontSize: 14,
//                   style: GlobalStyles.boldStyle
//                       .copyWith(color: ColorConstants().grey1MBKE)),
//             ],
//           ),
//         ),
//         Expanded(
//           child: Row(
//             children: [
//               Radio<SingingCharacter>(
//                 activeColor: ColorConstants().yellow2MBKE,
//                 value: SingingCharacter.email,
//                 groupValue: _character,
//                 onChanged: (SingingCharacter? value) {
//                   setState(() {
//                     _character = value;
//                   });
//                 },
//               ),
//               AutoSizeText('Email',
//                   minFontSize: 12,
//                   maxFontSize: 14,
//                   style: GlobalStyles.boldStyle
//                       .copyWith(color: ColorConstants().grey1MBKE)),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
