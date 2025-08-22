// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';

// class ChangePasswordScreen extends StatefulWidget {
//   const ChangePasswordScreen({super.key});

//   @override
//   State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
// }

// class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0,
//         shadowColor: Colors.transparent,
//         title: AutoSizeText(
//           maxFontSize: 20,
//           minFontSize: 18,
//           LocaleKeys.changePassword.tr(),
//           style: Theme.of(context)
//               .textTheme
//               .headline2!
//               .copyWith(fontWeight: FontWeight.w700),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(20),
//         child: ListView(children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.customerNumber.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               Text(
//                 'Bui Thị Ngọc Sương',
//                 style: GlobalStyles.boldStyle
//                     .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
//               )
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.customerID.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               Text(
//                 'Bui Thị Ngọc Sương',
//                 style: GlobalStyles.boldStyle
//                     .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
//               )
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.fullName.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               Text(
//                 'Bui Thị Ngọc Sương',
//                 style: GlobalStyles.boldStyle
//                     .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
//               )
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.oldPassword.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               SizedBox(
//                 width: GetSize().getWidth(context) / 2,
//                 child: TextFormField(
//                   // controller: textEditingController,
//                   // autofocus: true,
//                   obscureText: true,
//                   // textAlign: TextAlign.end,
//                   decoration: InputDecoration(
//                     contentPadding: EdgeInsets.all(10),
//                     isCollapsed: true,

//                     labelStyle: GlobalStyles.normalStyle,
//                     hintStyle: GlobalStyles.boldStyle.copyWith(
//                         color: ColorConstants().grey1MBKE, fontSize: 12),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     // errorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // focusedErrorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // // filled: true,
//                   ),

//                   style: GlobalStyles.boldStyle.copyWith(
//                       color: ColorConstants().white1MBKE, fontSize: 14),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.newPassword.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               SizedBox(
//                 width: GetSize().getWidth(context) / 2,
//                 child: TextFormField(
//                   // controller: textEditingController,
//                   // autofocus: true,
//                   obscureText: true,
//                   // textAlign: TextAlign.end,
//                   decoration: InputDecoration(
//                     contentPadding: EdgeInsets.all(10),
//                     isCollapsed: true,

//                     labelStyle: GlobalStyles.normalStyle,
//                     hintStyle: GlobalStyles.boldStyle.copyWith(
//                         color: ColorConstants().grey1MBKE, fontSize: 12),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     // errorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // focusedErrorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // // filled: true,
//                   ),

//                   style: GlobalStyles.boldStyle.copyWith(
//                       color: ColorConstants().white1MBKE, fontSize: 14),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 LocaleKeys.verifyNewPassword.tr(),
//                 style: GlobalStyles.boldStyle
//                     .copyWith(fontSize: 14, color: ColorConstants().grey1MBKE),
//               ),
//               SizedBox(
//                 width: GetSize().getWidth(context) / 2,
//                 child: TextFormField(
//                   // controller: textEditingController,
//                   // autofocus: true,
//                   obscureText: true,
//                   // textAlign: TextAlign.end,
//                   decoration: InputDecoration(
//                     contentPadding: EdgeInsets.all(10),
//                     isCollapsed: true,

//                     labelStyle: GlobalStyles.normalStyle,
//                     hintStyle: GlobalStyles.boldStyle.copyWith(
//                         color: ColorConstants().grey1MBKE, fontSize: 12),
//                     enabledBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderSide: BorderSide(
//                         color: Colors.white,
//                         width: 1,
//                       ),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     // errorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // focusedErrorBorder: OutlineInputBorder(
//                     //   borderSide: BorderSide(
//                     //     color: Color(0x00000000),
//                     //     width: 2,
//                     //   ),
//                     //   borderRadius: BorderRadius.circular(2),
//                     // ),
//                     // // filled: true,
//                   ),

//                   style: GlobalStyles.boldStyle.copyWith(
//                       color: ColorConstants().white1MBKE, fontSize: 14),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 15,
//           ),
//           Row(
//             children: [
//               Expanded(
//                 child: Padding(
//                     padding: const EdgeInsets.only(left: 0, right: 0),
//                     child: InkWell(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: Container(
//                         // width: double.infinity,
//                         height: 40,
//                         child: Center(
//                             child: Text(LocaleKeys.reset.tr(),
//                                 style: GlobalStyles.boldStyle.copyWith(
//                                     fontWeight: FontWeight.w700,
//                                     color: ColorConstants().black1MBKE))),
//                         decoration: BoxDecoration(
//                           color: ColorConstants().grey7MBKE.withOpacity(1),
//                           borderRadius: BorderRadius.circular(5),
//                         ),
//                       ),
//                     )),
//               ),
//               SizedBox(
//                 width: 10,
//               ),
//               Expanded(
//                 child: Padding(
//                     padding: const EdgeInsets.only(left: 0, right: 0),
//                     child: InkWell(
//                       onTap: () {
//                         // ontap!(textEditingController.text);
//                       },
//                       child: Container(
//                         // width: double.infinity,
//                         height: 40,
//                         child: Center(
//                             child: Text(LocaleKeys.Confirm.tr(),
//                                 style: GlobalStyles.boldStyle.copyWith(
//                                     fontWeight: FontWeight.w700,
//                                     color: ColorConstants().black1MBKE))),
//                         decoration: BoxDecoration(
//                           color: ColorConstants().yellow2MBKE.withOpacity(1),
//                           borderRadius: BorderRadius.circular(5),
//                         ),
//                       ),
//                     )),
//               ),
//             ],
//           ),
//         ]),
//       ),
//     );
//   }
// }
