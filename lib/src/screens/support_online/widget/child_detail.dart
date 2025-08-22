import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';

class ChildDetail extends StatefulWidget {
  String tieuDe;
  String chiTiet;
  Icon? icon;
  Function()? onTap;
  ChildDetail(
      {super.key,
      required this.chiTiet,
      required this.tieuDe,
      this.icon,
      this.onTap});

  @override
  State<ChildDetail> createState() => _ChildDetailState();
}

class _ChildDetailState extends State<ChildDetail> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        width: GetSize().getWidth(context) - 20,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
                color: ColorConstants().white1MBKE,
                width: 1,
                style: BorderStyle.solid),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(
                child: AutoSizeText(widget.tieuDe,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey3MBKE,
                      fontSize: 15,
                    )),
              ),
              SizedBox(
                height: 50,
                width: GetSize().getWidth(context) - 100,
                child: AutoSizeText(widget.chiTiet,
                    overflow: TextOverflow.clip,
                    style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().white1MBKE,
                      fontSize: 15,
                    )),
              ),
            ]),
            if (widget.icon != null) ...[widget.icon!],
          ],
        ),
      ),
    );
  }
}
