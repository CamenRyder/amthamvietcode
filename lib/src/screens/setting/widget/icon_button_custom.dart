import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class IconButtonCustom extends StatefulWidget {
  String? urlIcon;
  String text;
  Widget? icon;
  Color? color;
  Function() onTap;
  IconButtonCustom(
      {super.key,
      required this.onTap,
      required this.text,
      this.icon,
      this.color,
      this.urlIcon});

  @override
  State<IconButtonCustom> createState() => _IconButtonCustomState();
}

class _IconButtonCustomState extends State<IconButtonCustom> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.fromLTRB(0, 10, 0, 10),
        child: Row(children: [
          if (widget.icon != null) ...[
            widget.icon!
          ] else ...[
            SvgPicture.asset(
              widget.urlIcon!,color: widget.color,
              height: 25,
              width: 25,
            ),
          ],
          const SizedBox(
            width: 10,
          ),
          AutoSizeText(widget.text,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .copyWith(fontWeight: FontWeight.w400, fontSize: 16))
        ]),
      ),
    );
  }
}
