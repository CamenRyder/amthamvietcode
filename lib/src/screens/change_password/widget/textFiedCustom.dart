import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class ChangePasswordTextFiled extends StatefulWidget {
  TextEditingController textEditingController;
  String text;
  Function(String) onChanged;
  ChangePasswordTextFiled(
      {super.key,
      required this.textEditingController,
      required this.text,
      required this.onChanged});

  @override
  State<ChangePasswordTextFiled> createState() =>
      _ChangePasswordTextFiledState();
}

class _ChangePasswordTextFiledState extends State<ChangePasswordTextFiled> {
  bool passwordVisibility = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: ColorConstants.white1MBKED,
      controller: widget.textEditingController,
      onChanged: (value) {
        widget.onChanged(value);
      },
      // controller: textEditingController,
      // autofocus: true,
      obscureText: passwordVisibility,
      // textAlign: TextAlign.end,
      decoration: InputDecoration(
        // isCollapsed: true,
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().red1MBKE,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().red1MBKE,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.all(10),
        isCollapsed: false,
        suffixIcon: InkWell(
          onTap: () => setState(
            () => passwordVisibility = !passwordVisibility,
          ),
          focusNode: FocusNode(skipTraversal: true),
          child: Icon(
            passwordVisibility
                ? Icons.visibility_outlined
                : Icons.visibility_off_outlined,
            color: Color(0xFF757575),
            size: 22,
          ),
        ),
        labelStyle: GlobalStyles.normalStyle,
        hintStyle: GlobalStyles.boldStyle
            .copyWith(color: ColorConstants().grey1MBKE, fontSize: 12),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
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

      validator: (value) {
        if (value?.isEmpty ?? true) {
          return '${widget.text} is required.';
        }
        return null;
      },
      style: GlobalStyles.boldStyle
          .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
    );
  }
}
