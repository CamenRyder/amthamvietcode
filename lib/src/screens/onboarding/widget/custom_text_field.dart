// ignore: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class CustomTextField extends StatefulWidget {
  String? text;
  String hintText;
  bool? isPass;
  TextEditingController controller;
  CustomTextField(
      {super.key,
      required this.hintText,
      this.text,
      this.isPass = false,
      required this.controller});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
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
          padding: const EdgeInsets.fromLTRB(0.0, 5.0, 0, 5.0),
          child: AutoSizeText(
            widget.text ?? "",
            minFontSize: 12,
            maxFontSize: 16,
            style: GlobalStyles.boldStyle.copyWith(
              color: ColorConstants().grey2MBKE,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        TextFormField(
          controller: widget.controller,
          obscureText: passwordVisibility,
          maxLength: null,
          style: GlobalStyles.normalStyle.copyWith(color: Colors.black),
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return '${widget.text} is required.';
            }
            return null;
          },
          decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: GlobalStyles.boldStyle.copyWith(
                  color: ColorConstants().grey3MBKE,
                  fontWeight: FontWeight.w500,
                  fontSize: 18),
              enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0x00000000),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(4.0))),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(
                  color: Color(0x00000000),
                  width: 0,
                ),
                borderRadius: BorderRadius.all(Radius.circular(4.0)),
              ),
              filled: true,
              fillColor: Color(0xC1C4C4C4),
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
                        size: 22,
                      ),
                    )
                  : null),
        ),
      ],
    );
  }
}
