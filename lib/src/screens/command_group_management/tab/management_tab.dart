// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';
// import 'package:msvn/src/screens/command_group_management/widget/dialog_widget/dialog_add_command_group.dart';
// import 'package:msvn/src/screens/command_group_management/widget/dialog_widget/dialog_delete.dart';
// import 'package:msvn/src/screens/command_group_management/widget/item_management_tab.dart';
// import 'package:msvn/src/screens/order_confirmation/widget/checkbox_custom.dart';
// import 'package:msvn/src/widgets/constants.dart';
// import 'package:shared/modules/command_group_management/model/item_group_deal.dart';

// class ManagementTab extends StatefulWidget {
//   TabController tabController;
//   CGMOperationScreenBloc cgmOperationScreenBloc;
//   List<int> listCheck;
//   ManagementTab(
//       {super.key,
//       required this.tabController,
//       required this.listCheck,
//       required this.cgmOperationScreenBloc});

//   @override
//   State<ManagementTab> createState() => _ManagementTabState();
// }

// class _ManagementTabState extends State<ManagementTab> {
//   bool modeSelectGroup = false;
//   bool selectAll = false;
//   List<int> listCheck = [];
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
//       bloc: widget.cgmOperationScreenBloc,
//       listener: (BuildContext context, CGMOperationScreenState state) {
//         if (state is CGMOperationScreenModeSelectGroup) {
//           setState(() {
//             modeSelectGroup = true;
//           });
//         }
//         if (state is CGMOperationScreenUnModeSelectGroup) {
//           setState(() {
//             modeSelectGroup = false;
//           });
//         }
//         if (state is CGMOperationScreenSelectAll) {
//           setState(() {
//             selectAll = true;
//           });
          
//         }
//         if (state is CGMOperationScreenUnSelectAll) {
//           // setState(() {
//           //   selectAll = false;
//           // });
//         }
//         if (state is CGMOperationScreenSelectItem) {
//           if (state.listItemSelect.length == listItemGroupDeal.length) {
//             print("value true");
//             setState(() {
//               selectAll = true;
//             });
//           } else {
//             print("value111 true");
//             setState(() {
//               selectAll = false;
//             });
//           }
//         }

//         // if (state is CGMOperationScreenUnIconSelectAll) {
//         //   setState(() {
//         //     selectAll = false;
//         //   });
//         // }
//       },
//       child: Column(
//         children: [
//           if (modeSelectGroup == true) ...[
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: CheckboxCustom(
//                     value: selectAll,
//                     onCheck: (_value) {
//                       // setState(() {
//                       //   selectAll = _value;
//                       // });
//                       // widget.cgmOperationScreenBloc
//                       //     .add(CGMOperationScreenEventSeletAll());
//                       // widget.cgmOperationScreenBloc
//                       //     .emit(CGMOperationScreenSelectAll());
//                       print("CheckboxCustom value: " + _value.toString());
//                       if (_value == true) {
//                         print("CheckboxCustom true");
//                         widget.cgmOperationScreenBloc.add(
//                             CGMOperationScreenEventSelectItem(
//                                 listItemSelect: listItemGroupDeal));
//                       } else {
//                         widget.cgmOperationScreenBloc.add(
//                             CGMOperationScreenEventSelectItem(
//                                 listItemSelect: []));
//                       }
//                       //  else {
//                       //   widget.cgmOperationScreenBloc
//                       //       .emit(CGMOperationScreenUnSelectAll());
//                       // }
//                       // widget.onCheck(value);
//                     },
//                     childTitle: Text(
//                       "Chọn tất cả",
//                       style: GlobalStyles2.normalStyle.copyWith(
//                           color: ColorConstants().mainColor,
//                           fontSize: titleSize,
//                           fontWeight: FontWeight.w600),
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: Container(
//                     alignment: Alignment.centerRight,
//                     child: InkWell(
//                       onTap: () {
//                         widget.cgmOperationScreenBloc
//                             .emit(CGMOperationScreenUnModeSelectGroup());
//                       },
//                       child: Text(
//                         "Thoát sửa",
//                         style: GlobalStyles2.normalStyle.copyWith(
//                             color: ColorConstants().mainColor,
//                             fontSize: titleSize,
//                             fontWeight: FontWeight.w400),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(
//               height: 20,
//             ),
//           ],

//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   for (int index = 0; index < listItemGroupDeal.length; index++)
//                     TemManagementTab(
//                       onCheck: (value) {
//                         // print("đòng 88");
//                         // if (value == true) {
//                         //   print("đòng 89");
//                         //   listCheck = widget.listCheck;
//                         //   listCheck.add(index);
//                         //   print("đòng 90");
//                         //   widget.cgmOperationScreenBloc
//                         //       .emit(CGMOperationScreenInitial());
//                         //   print("đòng 92");
//                         //   // widget.cgmOperationScreenBloc.emit(
//                         //   //     CGMOperationScreenGetListCheckDone(
//                         //   //         listCheck, true));
//                         //   print("đòng 95");
//                         // } else {
//                         //   listCheck = widget.listCheck;
//                         //   listCheck.remove(index);
//                         //   print("đòng 97");
//                         //   widget.cgmOperationScreenBloc
//                         //       .emit(CGMOperationScreenInitial());
//                         //   print("đòng 99");
//                         //   // widget.cgmOperationScreenBloc.emit(
//                         //   //     CGMOperationScreenGetListCheckDone(
//                         //   //         listCheck, true));
//                         //   print("đòng 102");
//                         // }
//                       },
//                       cgmOperationScreenBloc: widget.cgmOperationScreenBloc,
//                       itemGroupDeal: listItemGroupDeal[index],
//                     ),
//                   SizedBox(
//                     height: 15,
//                   ),
//                   modeSelectGroup == false
//                       ? InkWell(
//                           onTap: () {
//                             showDialog(
//                                 context: context,
//                                 builder: (context) => DialogAdCommandGroup());
//                           },
//                           child: Row(
//                             children: [
//                               Text(
//                                 "Thêm nhóm lệnh mới",
//                                 style: GlobalStyles2.normalStyle.copyWith(
//                                     color: ColorConstants().mainColor,
//                                     fontSize: titleSize,
//                                     fontWeight: FontWeight.w400),
//                               ),
//                               SizedBox(
//                                 width: 10,
//                               ),
//                               Icon(
//                                 Icons.add_circle,
//                                 size: 18,
//                                 color: ColorConstants().mainColor,
//                               )
//                             ],
//                           ),
//                         )
//                       : SizedBox(),
//                   SizedBox(
//                     height: 10,
//                   )
//                 ],
//               ),
//             ),
//           ),
//           modeSelectGroup
//               ? RowButtonManagementTab(
//                   cgmOperationScreenBloc: widget.cgmOperationScreenBloc,
//                   tabController: widget.tabController)
//               : Container(
//                   color: Theme.of(context).scaffoldBackgroundColor,
//                   margin: const EdgeInsets.only(bottom: 25),
//                   width: GetSize().getWidth(context),
//                   height: 50,
//                   child: Container(
//                     height: 15,
//                     padding: EdgeInsets.symmetric(vertical: 10),
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(14),
//                         color: ColorConstants().blue1MBKE
//                         // : ColorConstants().yellowRelease.withOpacity(0.4),
//                         ),
//                     child: InkWell(
//                       borderRadius: BorderRadius.circular(14),
//                       onTap: () {
//                         widget.cgmOperationScreenBloc
//                             .emit(CGMOperationScreenModeSelectGroup());
//                       },
//                       child: Center(
//                         child: Text(
//                           LocaleKeys.Confirm.tr(),
//                           style: GlobalStyles.normalStyle.copyWith(
//                               fontSize: appBarSize,
//                               color: ColorConstants().white1MBKE,
//                               fontWeight: FontWeight.w600),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//           // ? Container(
//           //     color: Theme.of(context).scaffoldBackgroundColor,
//           //     padding: const EdgeInsets.only(bottom: 25),
//           //     width: GetSize().getWidth(context),
//           //     height: 50,
//           //     child: Container(
//           //       height: 15,
//           //       padding: EdgeInsets.symmetric(vertical: 10),
//           //       decoration: BoxDecoration(
//           //           borderRadius: BorderRadius.circular(14),
//           //           color: ColorConstants().blue1MBKE
//           //           // : ColorConstants().yellowRelease.withOpacity(0.4),
//           //           ),
//           //       child: InkWell(
//           //         borderRadius: BorderRadius.circular(14),
//           //         onTap: () {},
//           //         child: Center(
//           //           child: Text(
//           //             LocaleKeys.Confirm.tr(),
//           //             style: GlobalStyles.normalStyle.copyWith(
//           //                 fontSize: appBarSize,
//           //                 color: ColorConstants().white1MBKE,
//           //                 fontWeight: FontWeight.w600),
//           //             textAlign: TextAlign.center,
//           //           ),
//           //         ),
//           //       ),
//           //     ),
//           //   )
//           // : SizedBox(
//           //     width: GetSize().getWidth(context),
//           //     height: 50,
//           //     child: Row(
//           //       children: [
//           //         Container(
//           //           color: Theme.of(context).scaffoldBackgroundColor,
//           //           padding: const EdgeInsets.only(bottom: 25),
//           //           child: Container(
//           //             padding: EdgeInsets.symmetric(vertical: 10),
//           //             width: double.infinity,
//           //             height: 50,
//           //             decoration: BoxDecoration(
//           //                 borderRadius: BorderRadius.circular(14),
//           //                 color: ColorConstants().yellow4MBKE
//           //                 // : ColorConstants().yellowRelease.withOpacity(0.4),
//           //                 ),
//           //             child: InkWell(
//           //               borderRadius: BorderRadius.circular(14),
//           //               onTap: () {},
//           //               child: Center(
//           //                 child: Text(
//           //                   LocaleKeys.edited.tr(),
//           //                   style: GlobalStyles.normalStyle.copyWith(
//           //                       fontSize: appBarSize,
//           //                       color: ColorConstants().white1MBKE,
//           //                       fontWeight: FontWeight.w600),
//           //                   textAlign: TextAlign.center,
//           //                 ),
//           //               ),
//           //             ),
//           //           ),
//           //         ),
//           //         Container(
//           //           color: Theme.of(context).scaffoldBackgroundColor,
//           //           padding: const EdgeInsets.only(bottom: 25),
//           //           child: Container(
//           //             padding: EdgeInsets.symmetric(vertical: 10),
//           //             width: double.infinity,
//           //             height: 50,
//           //             decoration: BoxDecoration(
//           //                 borderRadius: BorderRadius.circular(14),
//           //                 color: ColorConstants().grey20MBKE
//           //                 // : ColorConstants().yellowRelease.withOpacity(0.4),
//           //                 ),
//           //             child: InkWell(
//           //               borderRadius: BorderRadius.circular(14),
//           //               onTap: () {},
//           //               child: Center(
//           //                 child: Text(
//           //                   LocaleKeys.cancel.tr(),
//           //                   style: GlobalStyles.normalStyle.copyWith(
//           //                       fontSize: appBarSize,
//           //                       color: ColorConstants().white1MBKE,
//           //                       fontWeight: FontWeight.w600),
//           //                   textAlign: TextAlign.center,
//           //                 ),
//           //               ),
//           //             ),
//           //           ),
//           //         )
//           //       ],
//           //     ),
//           //   )

//           // // widget.editing
//           //     ? SizedBox(
//           //         height: 40,
//           //         child: Row(
//           //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //           children: [
//           //             Text(
//           //               "Xoá",
//           //               style: GlobalStyles2.normalStyle.copyWith(
//           //                   color: ColorConstants().mainColor,
//           //                   fontSize: titleSize,
//           //                   fontWeight: FontWeight.w400),
//           //             ),
//           //             Text(
//           //               "Sửa",
//           //               style: GlobalStyles2.normalStyle.copyWith(
//           //                   color: ColorConstants().mainColor,
//           //                   fontSize: titleSize,
//           //                   fontWeight: FontWeight.w400),
//           //             ),
//           //           ],
//           //         ),
//           //       )
//           //     : SizedBox()
//         ],
//       ),
//     );
//   }

//   bool _checkIndexInList(int index) {
//     try {
//       for (int i = 0; i < widget.listCheck.length; i++) {
//         if (listCheck[i] == index) {
//           return true;
//         }
//       }
//       return false;
//     } catch (e) {
//       return false;
//     }
//   }
// }

// class RowButtonManagementTab extends StatefulWidget {
//   CGMOperationScreenBloc cgmOperationScreenBloc;
//   TabController tabController;
//   RowButtonManagementTab(
//       {super.key,
//       required this.cgmOperationScreenBloc,
//       required this.tabController});

//   @override
//   State<RowButtonManagementTab> createState() => _RowButtonManagementTabState();
// }

// class _RowButtonManagementTabState extends State<RowButtonManagementTab> {
//   List<int> listCheck = [];
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 25),
//       width: GetSize().getWidth(context),
//       height: 50,
//       child: Row(
//         children: [
//           Expanded(
//             child:
//                 BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
//               bloc: widget.cgmOperationScreenBloc,
//               listener:
//                   (BuildContext context, CGMOperationScreenState state) {},
//               child: Container(
//                 color: Theme.of(context).scaffoldBackgroundColor,
//                 child: Container(
//                   padding: EdgeInsets.symmetric(vertical: 10),
//                   height: 50,
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(14),
//                       color: listCheck.length == 1
//                           ? ColorConstants().yellow4MBKE
//                           : ColorConstants().yellow4MBKE.withOpacity(0.2)
//                       // : ColorConstants().yellowRelease.withOpacity(0.4),
//                       ),
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(14),
//                     onTap: listCheck.length == 1
//                         ? () {
//                             widget.tabController.animateTo(1);
//                           }
//                         : () {},
//                     child: Center(
//                       child: Text(
//                         LocaleKeys.mts_fix.tr(),
//                         style: GlobalStyles.normalStyle.copyWith(
//                             fontSize: appBarSize,
//                             color: ColorConstants().white1MBKE,
//                             fontWeight: FontWeight.w600),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             width: 20,
//           ),
//           Expanded(
//             child: Container(
//               color: Theme.of(context).scaffoldBackgroundColor,
//               child: Container(
//                 padding: EdgeInsets.symmetric(vertical: 10),
//                 height: 50,
//                 decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: ColorConstants().grey20MBKE
//                     // : ColorConstants().yellowRelease.withOpacity(0.4),
//                     ),
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(14),
//                   onTap: () {
//                     showDialog(
//                         context: context,
//                         builder: (context) {
//                           return DialogDelete(
//                             onTabDone: () {
//                               Navigator.pop(context);
//                             },
//                           );
//                         });
//                   },
//                   child: Center(
//                     child: Text(
//                       LocaleKeys.delete.tr(),
//                       style: GlobalStyles.normalStyle.copyWith(
//                           fontSize: appBarSize,
//                           color: ColorConstants().white1MBKE,
//                           fontWeight: FontWeight.w600),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
