// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:shared/modules/command_group_management/model/item_group_deal.dart';

// import 'checkbox_custom.dart';

// class TemManagementTab extends StatefulWidget {
//   Function(bool) onCheck;
//   CGMOperationScreenBloc cgmOperationScreenBloc;
//   ItemGroupDealModel itemGroupDeal;
//   TemManagementTab(
//       {super.key,
//       required this.cgmOperationScreenBloc,
//       required this.onCheck,
//       required this.itemGroupDeal});

//   @override
//   State<TemManagementTab> createState() => _TemManagementTabState();
// }

// bool modSelectGroup = false;
// bool checkValue = false;

// class _TemManagementTabState extends State<TemManagementTab> {
//   List<ItemGroupDealModel> _listItemSelect = [];
//   // bool _changeCheckValue(List<ItemGroupDealModel> listItemSelect) {
//   //   bool _value = false;
//   //   for (int i = 0; i < listItemSelect.length; i++) {
//   //     print(" _changeCheckValue .listItemGroupDeal.id: " +
//   //         widget.itemGroupDeal.id +
//   //         " listItemSelect[i].id: " +
//   //         listItemSelect[i].id);
//   //     if (widget.itemGroupDeal.id == listItemSelect[i].id) {
//   //       _value = true;
//   //     }
//   //   }
//   //   return _value;
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//         child: BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
//             bloc: widget.cgmOperationScreenBloc,
//             listener: (context, CGMOperationScreenState state) {
//               print("CGMOperationScreenState TemManagementTab: " +
//                   state.toString());
//               if (state is CGMOperationScreenModeSelectGroup) {
//                 print("CGMOperationScreenModeSelectGroup 1");
//                 setState(() {
//                   modSelectGroup = true;
//                 });
//               }
//               if (state is CGMOperationScreenUnModeSelectGroup) {
//                 setState(() {
//                   modSelectGroup = false;
//                 });
//               }
//               if (state is CGMOperationScreenSelectAll) {
//                 print("CGMOperationScreenModeSelectGroup 2");
//                 print("CGMOperationScreenSelectItem length: " +
//                     state.listItemSelect.length.toString());
//                 setState(() {
//                   print("check value");
//                   _listItemSelect = state.listItemSelect;
//                 });
//               }
//               if (state is CGMOperationScreenUnSelectAll) {
//                 setState(() {
//                   _listItemSelect = [];
//                   // checkValue = false;
//                 });
//               }
//               if (state is CGMOperationScreenSelectItem) {
//                 print("CGMOperationScreenSelectItem length: " +
//                     state.listItemSelect.length.toString());
//                 setState(() {
//                   _listItemSelect = state.listItemSelect;
//                   checkValue =
//                       state.listItemSelect.contains(widget.itemGroupDeal);

//                   print(" _changeCheckValue return2 " + checkValue.toString());
//                 });
//               }
//               if (state is CGMOperationScreenUnModeSelectGroup) {
//                 widget.cgmOperationScreenBloc
//                     .add(CGMOperationScreenEventSelectItem(listItemSelect: []));
//               }
//             },
//             child: CheckboxCustomCGM(
//               isShow: modSelectGroup,
//               itemGroupDeal: widget.itemGroupDeal,
//               value: checkValue,
//               cgmOperationScreenBloc: widget.cgmOperationScreenBloc,
//               onCheck: (value) {
//                 if (value) {
//                   _listItemSelect.add(widget.itemGroupDeal);
//                   widget.cgmOperationScreenBloc.add(
//                       CGMOperationScreenEventSelectItem(
//                           listItemSelect: _listItemSelect));
//                 } else {
//                   print("chạy delete");
//                   List<ItemGroupDealModel> _list = [];
//                   for (int i = 0; i < _listItemSelect.length; i++) {
//                     if (_listItemSelect[i].id != widget.itemGroupDeal.id) {
//                       print("chạy delete add " + _listItemSelect[i].id);
//                       _list.add(_listItemSelect[i]);
//                     }
//                   }
//                   setState(() {
//                     _listItemSelect = _list;
//                   });
//                   widget.cgmOperationScreenBloc.add(
//                       CGMOperationScreenEventSelectItem(listItemSelect: _list));
//                 }
//                 print("CGMOperationScreenState value on click: " +
//                     widget.itemGroupDeal.id);
//                 widget.cgmOperationScreenBloc.add(
//                     CGMOperationScreenEventSelectItem(
//                         listItemSelect: _listItemSelect));
//               },
//               childTitle: Container(
//                 decoration: BoxDecoration(
//                   border: Border(
//                     top: BorderSide(
//                       width: 0.5,
//                       color: ColorConstants().mainColor,
//                     ),
//                     bottom: BorderSide(
//                       width: 0.5,
//                       color: ColorConstants().mainColor,
//                     ),
//                   ),
//                 ),
//                 padding: EdgeInsets.only(top: 15, bottom: 15),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           "Nhóm " + widget.itemGroupDeal.id,
//                           style: GlobalStyles2.normalStyle.copyWith(
//                               color: ColorConstants().white1MBKE,
//                               fontSize: titleSize,
//                               fontWeight: FontWeight.w400),
//                         ),
//                         Spacer(),
//                         Text(
//                           "Mã nhóm",
//                           style: GlobalStyles2.normalStyle.copyWith(
//                               color: ColorConstants().grey14MBKE,
//                               fontSize: titleSize,
//                               fontWeight: FontWeight.w400),
//                         ),
//                         SizedBox(
//                           width: 10,
//                         ),
//                         Text(
//                           "722",
//                           style: GlobalStyles2.normalStyle.copyWith(
//                               color: ColorConstants().white1MBKE,
//                               fontSize: titleSize,
//                               fontWeight: FontWeight.w400),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 10,
//                     ),
//                     Text(
//                       "Nhóm này sử dụng để đặt lô lẻ",
//                       style: GlobalStyles2.normalStyle.copyWith(
//                           color: ColorConstants().grey14MBKE,
//                           fontSize: titleSize,
//                           fontWeight: FontWeight.w400),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//             // : Container(
//             //     decoration: BoxDecoration(
//             //       border: Border(
//             //         top: BorderSide(
//             //           width: 0.5,
//             //           color: ColorConstants().mainColor,
//             //         ),
//             //         bottom: BorderSide(
//             //           width: 0.5,
//             //           color: ColorConstants().mainColor,
//             //         ),
//             //       ),
//             //     ),
//             //     padding: EdgeInsets.only(top: 15, bottom: 15),
//             //     child: Column(
//             //       crossAxisAlignment: CrossAxisAlignment.start,
//             //       children: [
//             //         Row(
//             //           children: [
//             //             Text(
//             //               "Nhóm 1",
//             //               style: GlobalStyles2.normalStyle.copyWith(
//             //                   color: ColorConstants().white1MBKE,
//             //                   fontSize: titleSize,
//             //                   fontWeight: FontWeight.w400),
//             //             ),
//             //             Spacer(),
//             //             Text(
//             //               "Mã nhóm",
//             //               style: GlobalStyles2.normalStyle.copyWith(
//             //                   color: ColorConstants().grey14MBKE,
//             //                   fontSize: titleSize,
//             //                   fontWeight: FontWeight.w400),
//             //             ),
//             //             SizedBox(
//             //               width: 10,
//             //             ),
//             //             Text(
//             //               "722",
//             //               style: GlobalStyles2.normalStyle.copyWith(
//             //                   color: ColorConstants().white1MBKE,
//             //                   fontSize: titleSize,
//             //                   fontWeight: FontWeight.w400),
//             //             ),
//             //           ],
//             //         ),
//             //         SizedBox(
//             //           height: 10,
//             //         ),
//             //         Text(
//             //           "Nhóm này sử dụng để đặt lô lẻ",
//             //           style: GlobalStyles2.normalStyle.copyWith(
//             //               color: ColorConstants().grey14MBKE,
//             //               fontSize: titleSize,
//             //               fontWeight: FontWeight.w400),
//             //         ),
//             //       ],
//             //     ),
//             //   )),
//             ));
//   }
// }
