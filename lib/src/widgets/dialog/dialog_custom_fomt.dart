import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

Future<void> dialogCustomFomt(BuildContext context, double? height,
    String title, Widget? content, Function()? ontap) async {
  return showDialog<void>(
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return ChildDialog(
        content: content,
        title: title,
        ontap: ontap,
        height: height,
      );
      // return Container(
      //   margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
      //   child: AlertDialog(
      //     insetPadding: EdgeInsets.zero,
      //     titlePadding: EdgeInsets.zero,
      //     contentPadding: EdgeInsets.zero,
      //     backgroundColor: Color(0xFF171E26),
      //     shape: ContinuousRectangleBorder(
      //       borderRadius: BorderRadius.circular(10),
      //     ),
      //     title: Container(
      //       color: ColorConstants.grey1MBKED.withOpacity(0.2),
      //       child: Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           SizedBox(
      //             height: 15,
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.only(left: 10),
      //             child: Text(
      //               "Order conformation",
      //               style: GlobalStyles.boldStyle.copyWith(
      //                   color: ColorConstants().yellow2MBKE, fontSize: 16),
      //             ),
      //           ),
      //           SizedBox(
      //             height: 10,
      //           ),
      //         ],
      //       ),
      //     ),
      //     content: SizedBox(
      //       height: GetSize().getHeight(context) * 1 / 4,
      //       width: GetSize().getWidth(context),
      //       child: Padding(
      //         padding: const EdgeInsets.only(left: 30, right: 30, top: 10),
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //           children: [
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Tài khoản",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   subAccountItem.accountNo ?? "-",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //             // SizedBox(
      //             //   height: 8,
      //             // ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Tên khách hàng",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Expanded(
      //                   child: Text(
      //                     subAccountItem.customerName ?? "-",
      //                     overflow: TextOverflow.clip,
      //                     textAlign: TextAlign.end,
      //                     style: GlobalStyles.boldStyle.copyWith(
      //                         color: ColorConstants().white1MBKE, fontSize: 14),
      //                   ),
      //                 )
      //               ],
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Loại lệnh",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   "LO",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Mã CK",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   idStock,
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Giá (x1000)",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   price.toString(),
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Khối lượng",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   vol.toString(),
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text(
      //                   "Tổng giá trị",
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       fontSize: 14, color: ColorConstants().grey1MBKE),
      //                 ),
      //                 Text(
      //                   nf
      //                       .format((price * vol * 1000)),
      //                   style: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().white1MBKE, fontSize: 14),
      //                 )
      //               ],
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //     actions: <Widget>[
      //       Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //         children: [
      //           Text(
      //             "PIN",
      //             style: GlobalStyles.boldStyle
      //                 .copyWith(fontSize: 14, color: Colors.white),
      //           ),
      //           SizedBox(
      //             width: GetSize().getWidth(context) / 2,
      //             child: Padding(
      //               padding: const EdgeInsets.all(10.0),
      //               child: TextFormField(
      //                 controller: textEditingController,
      //                 // autofocus: true,
      //                 obscureText: true,
      //                 // textAlign: TextAlign.end,
      //                 decoration: InputDecoration(
      //                   hintText: 'Pin code',
      //                   labelStyle: GlobalStyles.normalStyle,
      //                   hintStyle: GlobalStyles.boldStyle.copyWith(
      //                       color: ColorConstants().grey1MBKE, fontSize: 12),
      //                   enabledBorder: OutlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.white,
      //                       width: 1,
      //                     ),
      //                     borderRadius: BorderRadius.circular(5),
      //                   ),
      //                   focusedBorder: OutlineInputBorder(
      //                     borderSide: BorderSide(
      //                       color: Colors.white,
      //                       width: 1,
      //                     ),
      //                     borderRadius: BorderRadius.circular(5),
      //                   ),
      //                   // errorBorder: OutlineInputBorder(
      //                   //   borderSide: BorderSide(
      //                   //     color: Color(0x00000000),
      //                   //     width: 2,
      //                   //   ),
      //                   //   borderRadius: BorderRadius.circular(2),
      //                   // ),
      //                   // focusedErrorBorder: OutlineInputBorder(
      //                   //   borderSide: BorderSide(
      //                   //     color: Color(0x00000000),
      //                   //     width: 2,
      //                   //   ),
      //                   //   borderRadius: BorderRadius.circular(2),
      //                   // ),
      //                   // // filled: true,
      //                 ),

      //                 style: GlobalStyles.boldStyle.copyWith(
      //                     color: ColorConstants().white1MBKE, fontSize: 14),
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //       Row(
      //         children: [
      //           Expanded(
      //             child: Padding(
      //                 padding: const EdgeInsets.only(left: 30, right: 30),
      //                 child: InkWell(
      //                   onTap: () {
      //                     Navigator.pop(context);
      //                   },
      //                   child: Container(
      //                     // width: double.infinity,
      //                     height: 40,
      //                     child: Center(
      //                         child: Text("Quay lại",
      //                             style: GlobalStyles.boldStyle.copyWith(
      //                                 color: ColorConstants().black1MBKE))),
      //                     decoration: BoxDecoration(
      //                       color: ColorConstants().grey7MBKE.withOpacity(1),
      //                       borderRadius: BorderRadius.circular(5),
      //                     ),
      //                   ),
      //                 )),
      //           ),
      //           Expanded(
      //             child: Padding(
      //                 padding: const EdgeInsets.only(left: 30, right: 30),
      //                 child: InkWell(
      //                   onTap: () {
      //                     ontap!(textEditingController.text);
      //                   },
      //                   child: Container(
      //                     // width: double.infinity,
      //                     height: 40,
      //                     child: Center(
      //                         child: Text("Mua",
      //                             style: GlobalStyles.boldStyle.copyWith(
      //                                 color: ColorConstants().white1MBKE))),
      //                     decoration: BoxDecoration(
      //                       color: ColorConstants().green2MBKE.withOpacity(1),
      //                       borderRadius: BorderRadius.circular(5),
      //                     ),
      //                   ),
      //                 )),
      //           ),
      //         ],
      //       ),
      //     ],
      //   ),
      // );
    },
  );
}

class ChildDialog extends StatefulWidget {
  Function()? ontap;
  double? height;
  Widget? content;
  String title;
  ChildDialog(
      {super.key,
      required this.ontap,
      required this.title,
      this.content,
      this.height});

  @override
  State<ChildDialog> createState() => _ChildDialogState();
}

class _ChildDialogState extends State<ChildDialog> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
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
          height: 40,
          color: ColorConstants.grey1MBKED.withOpacity(0.2),
          child: Center(
            child: Text(
              widget.title,
              style: GlobalStyles.boldStyle
                  .copyWith(color: ColorConstants().yellow2MBKE, fontSize: 16),
            ),
          ),
        ),
        content: widget.content,
        // content: SizedBox(
        //   // height: GetSize().getHeight(context) * 1 / 4,
        //   width: GetSize().getWidth(context),
        //   child: Text(
        //     LocaleKeys.fullName.tr(),
        //     style: GlobalStyles.boldStyle
        //         .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
        //   ),
        // ),

        actions: <Widget>[
          Row(
            children: [
              Expanded(
                child: Center(
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      // width: double.infinity,
                      height: 40,
                      width: 100,
                      child: Center(
                          child: Text(LocaleKeys.Back.tr(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE))),
                      decoration: BoxDecoration(
                        color: ColorConstants().grey7MBKE.withOpacity(1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: Center(
                  child: InkWell(
                    onTap: widget.ontap,
                    child: Container(
                      // width: double.infinity,
                      height: 40, width: 100,
                      child: Center(
                          child: Text(LocaleKeys.Confirm.tr(),
                              style: GlobalStyles.boldStyle.copyWith(
                                  color: ColorConstants().black1MBKE))),
                      decoration: BoxDecoration(
                        color: ColorConstants().yellow2MBKE.withOpacity(1),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),

              // Expanded(
              //   child: Padding(
              //       padding: const EdgeInsets.only(left: 30, right: 30),
              //       child: InkWell(
              //           onTap: () {
              //             ontap!(textEditingController.text);
              //           },
              //           child: styleButtton)),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
