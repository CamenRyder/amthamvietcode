import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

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
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
                color: Colors.white, width: 1, style: BorderStyle.solid),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              AutoSizeText(widget.tieuDe,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().grey3MBKE,
                      fontSize: 15,
                      fontWeight: FontWeight.w500)),
              AutoSizeText(widget.chiTiet,
                  overflow: TextOverflow.fade,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500)),
            ]),
            if (widget.icon != null) ...[widget.icon!],
          ],
        ),
      ),
    );
  }
}
