import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

Future<void> dialogNotificationError(BuildContext context, String title,
    Widget? content, Function()? ontap, bool? barrierDismissible) async {
  return showDialog<void>(
    barrierDismissible: barrierDismissible ?? true,
    context: context, useSafeArea: false,
    // barrierDismissible: false, // user must tap button!
    builder: (BuildContext context) {
      return NotificationDialog(
        content: Padding(
          padding: EdgeInsets.all(5),
          child: content,
        ),
        title: title,
        ontap: ontap,
      );
    },
  );
}

class NotificationDialog extends StatefulWidget {
  Function()? ontap;
  Widget? content;
  String title;
  NotificationDialog(
      {super.key, required this.ontap, required this.title, this.content});

  @override
  State<NotificationDialog> createState() => _NotificationDialogState();
}

class _NotificationDialogState extends State<NotificationDialog> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(15, 0, 15, 0),
      child: AlertDialog(
        insetPadding: EdgeInsets.zero,
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        backgroundColor: Color(0xFF171E26),
        shape: ContinuousRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Container(
          color: ColorConstants.grey1MBKED.withOpacity(0.2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              Center(
                child: Text(
                  widget.title,
                  style: GlobalStyles.boldStyle.copyWith(
                      color: ColorConstants().yellow2MBKE, fontSize: 16),
                ),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
        content: widget.content,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: InkWell(
              onTap: () {
                if (widget.ontap !=null) {
                  widget.ontap!();
                } else {
                  Navigator.pop(context);
                }
              },
              child: Container(
                // width: double.infinity,
                height: 40,
                child: Center(
                    child: Text(LocaleKeys.close.tr(),
                        style: GlobalStyles.boldStyle
                            .copyWith(color: ColorConstants().black1MBKE))),
                decoration: BoxDecoration(
                  color: ColorConstants().grey7MBKE.withOpacity(1),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}