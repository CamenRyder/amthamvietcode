// import 'package:flutter/material.dart';
// import 'package:msvn/main.dart';
// import 'package:shared/modules/command_group_management/model/item_group_deal.dart';

// class CheckboxCustomCGM extends StatefulWidget {
//   bool value;
//   Function(bool)? onCheck;
//   bool isShow;
//   Widget childTitle;
//   ItemGroupDealModel itemGroupDeal;
//   CGMOperationScreenBloc cgmOperationScreenBloc;
//   CheckboxCustomCGM(
//       {super.key,
//       required this.value,
//       required this.isShow,
//       required this.onCheck,
//       required this.childTitle,
//       required this.itemGroupDeal,
//       required this.cgmOperationScreenBloc});

//   @override
//   State<CheckboxCustomCGM> createState() => _CheckboxCustomCGMState();
// }

// class _CheckboxCustomCGMState extends State<CheckboxCustomCGM> {
//   late bool _value;
//   @override
//   void initState() {
//     // TODO: implement initState
//     _value = widget.value;
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (widget.isShow == true) {
//       return BlocListener<CGMOperationScreenBloc, CGMOperationScreenState>(
//         bloc: widget.cgmOperationScreenBloc,
//         listener: (context, state) {
//           if (state is CGMOperationScreenSelectAll) {
//             setState(() {
//               _value = true;
//             });
//           }
//           if (state is CGMOperationScreenUnSelectAll) {
//             setState(() {
//               _value = false;
//             });
//           }
//           if (state is CGMOperationScreenSelectItem) {
//             // for(int i=0;i<state.listItemSelect.length;i++){
//             //   if()
//             // }
//             print("CGMOperationScreenSelectItem length: " +
//                 state.listItemSelect.length.toString());
//             setState(() {
//               // _value = state.listItemSelect.contains(widget.itemGroupDeal);

//               print(" _changeCheckValue CheckboxCustomCGM return2 " +
//                   _value.toString());
//             });
//           }
//         },
//         child: MediaQuery(
//           data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//           child: SizedBox(
//             width: GetSize().getWidth(context) - 48,
//             child: GestureDetector(
//               onTap: widget.onCheck == null
//                   ? null
//                   : () {
//                       setState(() {
//                         _value = !_value;
//                       });
//                       widget.onCheck!(_value);
//                     },
//               child: Row(
//                 children: [
//                   Container(
//                     width: 25,
//                     height: 25,
//                     child: _value
//                         ? Icon(
//                             Icons.check,
//                             color: ColorConstants().white1MBKE,
//                             size: 20,
//                           )
//                         : SizedBox(),
//                     decoration: BoxDecoration(
//                       color: _value
//                           ? ColorConstants().mainColor
//                           : Colors.transparent,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: ColorConstants().mainColor),
//                     ),
//                   ),
//                   SizedBox(
//                     width: 15,
//                   ),
//                   Expanded(child: widget.childTitle)
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     } else {
//       return MediaQuery(
//           data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//           child: widget.childTitle);
//     }
//   }
// }
