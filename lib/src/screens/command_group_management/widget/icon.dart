import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/command_group_management/widget/simple_button.dart';
import 'package:msvn/src/widgets/constants.dart';

class BuildConditionRow extends StatefulWidget {
  String title;
  Function plusFunction;
  Function minusFunction;
  Function onChange;
  int numAdd;
  EdgeInsetsGeometry padding;
  int initialValue;
  BuildConditionRow({
    required this.numAdd,
    required this.title,
    required this.minusFunction,
    required this.plusFunction,
    required this.onChange,
    this.initialValue = 0,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<BuildConditionRow> createState() => _BuildConditionRowState();
}

class _BuildConditionRowState extends State<BuildConditionRow> {
  TextEditingController textController = TextEditingController();
  int number = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      textController.text = processNumber(widget.initialValue.toString());
      number = widget.initialValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.title,
              style: GlobalStyles2.normalStyle.copyWith(
                color: Theme.of(context).primaryColorDark,
                fontSize: textSize,
                fontWeight: FontWeight.w300,
              ),
              textAlign: TextAlign.left,
            ),
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 5, left: 15, right: 15),
            width: 180,
            height: 30,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: 0.5,
                  color: ColorConstants().blue1MBKE,
                ),
              ),
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SimpleButton(
                    text: "-",
                    function: () {
                      setState(() {
                        if (number > 0) {
                          number -= widget.numAdd;
                        }
                        if (number < 0) {
                          number = 0;
                        }
                        textController.text = processNumber(number.toString());
                      });
                      widget.minusFunction(number);
                    },
                  ),
                  Expanded(
                    child: TextField(
                      // inputFormatters: formatter,
                      controller: textController,
                      onChanged: (value) {
                        try {
                          setState(() {
                            number = int.parse(
                                textController.text.replaceAll(",", ""));
                          });
                          widget.onChange(number);
                        } catch (_) {}
                      },
                      keyboardType: TextInputType.number,
                      style: GlobalStyles2.normalStyle.copyWith(
                          color: Theme.of(context).primaryColorDark,
                          fontSize: titleSize,
                          fontWeight: FontWeight.w500),
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(border: InputBorder.none),
                    ),
                  ),
                  SimpleButton(
                    text: "+",
                    function: () {
                      setState(() {
                        number += widget.numAdd;
                        textController.text = processNumber(number.toString());
                      });
                      widget.plusFunction(number);
                    },
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}
