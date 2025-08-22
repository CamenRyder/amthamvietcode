import 'package:flutter/material.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/main.dart';
class CustomSpinBox extends StatefulWidget {
  Widget? incrementIcon;
  TextEditingController? textEditingController;
  Widget? decrementIcon;
  CustomSpinBox(
      {super.key,
      this.incrementIcon,
      this.decrementIcon,
      this.textEditingController});

  @override
  State<CustomSpinBox> createState() => _CustomSpinBoxState();
}

class _CustomSpinBoxState extends State<CustomSpinBox> {
  @override
  void initState() {
    // TODO: implement initState
    if (widget.textEditingController == null) {
      widget.textEditingController = new TextEditingController();
      widget.textEditingController!.text = "0";
    } else {
      widget.textEditingController!.text = "0";
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // ignore: sort_child_properties_last
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(children: [
          InkWell(
            onTap: () {
              widget.textEditingController!.text =
                  (double.parse(widget.textEditingController!.text) - 0.1)
                      .toString();
              setState(() {
                widget.textEditingController;
              });
            },
            child: widget.decrementIcon != null
                ? widget.decrementIcon!
                : const Icon(
                    Icons.horizontal_rule_rounded,
                    size: 30,
                  ),
          ),
          Expanded(
            child: TextFormField(
              keyboardType: TextInputType.numberWithOptions(),
              controller: widget.textEditingController,
              obscureText: false, textAlign: TextAlign.center,
              style:  GlobalStyles.normalStyle,
              // decoration: InputDecoration(
              //     // hintStyle: GlobalStyles.boldStyle.copyWith(),
              //     // hintText: '0',
              //     // hintStyle: FlutterFlowTheme.of(context).bodyText2,
              //     ),
              // style: FlutterFlowTheme.of(context).bodyText1,
            ),
          ),
          InkWell(
            onTap: () {
              widget.textEditingController!.text =
                  (double.parse(widget.textEditingController!.text) + 0.1)
                      .toString();
              setState(() {
                widget.textEditingController;
              });
            },
            child: widget.incrementIcon != null
                ? widget.incrementIcon!
                : const Icon(
                    Icons.add_rounded,
                    size: 30,
                  ),
          )
        ]),
      ),
      decoration: const BoxDecoration(
          color: Color(0x33848D9C),
          borderRadius: BorderRadius.all(Radius.circular(4))),
    );
  }
}
