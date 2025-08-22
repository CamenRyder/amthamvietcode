// ignore: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class TextFiledCustomLogin extends StatefulWidget {
  String? text;
  String hintText;
  bool? isPass;
  TextEditingController controller;
  TextFiledCustomLogin(
      {super.key,
      required this.hintText,
      this.text,
      this.isPass = false,
      required this.controller});

  @override
  State<TextFiledCustomLogin> createState() => _TextFiledCustomLoginState();
}

class _TextFiledCustomLoginState extends State<TextFiledCustomLogin> {
  bool passwordVisibility = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    passwordVisibility = widget.isPass!;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 3),
          child: AutoSizeText(
            widget.text ?? "",
            maxFontSize: 15,
            minFontSize: 13,
            style: GlobalStyles.boldStyle.copyWith(
              color: ColorConstants().black1MBKE,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        TextFormField(
          controller: widget.controller,
          obscureText: passwordVisibility,
          maxLength: null,
          style: GlobalStyles.normalStyle
              .copyWith(color: Colors.black, fontSize: 13),
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return '${widget.text} is required.';
            }
            return null;
          },
          decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 7, horizontal: 15),
              isCollapsed: true,
              hintText: widget.hintText,
              hintStyle: GlobalStyles.boldStyle.copyWith(
                  color: ColorConstants().grey3MBKE,
                  fontWeight: FontWeight.w400,
                  fontSize: 13),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0xFFC5C6CC),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0xFFC5C6CC),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              filled: true,
              suffixIconConstraints: BoxConstraints(
                  minWidth: 55,
                  minHeight:
                      20), // điều chỉnh vị trí suffixicon cách viền trong OutlineInputBorder
              suffixIcon: widget.isPass == true
                  ? InkWell(
                      onTap: () => setState(
                        () => passwordVisibility = !passwordVisibility,
                      ),
                      focusNode: FocusNode(skipTraversal: true),
                      child: Icon(
                        passwordVisibility
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Color(0xFF757575),
                        size: 13,
                      ),
                    )
                  : null),
        )
      ],
    );
  }
}
