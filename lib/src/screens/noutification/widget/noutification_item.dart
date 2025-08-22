import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/noutification/model/notification_model.dart';

class NoutificationItem extends StatefulWidget {
  NotificationModel notificationModel;
  Function() onTap;
  NoutificationItem(
      {super.key, required this.notificationModel, required this.onTap});

  @override
  State<NoutificationItem> createState() => _NoutificationItemState();
}

class _NoutificationItemState extends State<NoutificationItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        widget.onTap();
      },
      child: Container(
        // constraints: BoxConstraints(
        //   minHeight: widget.notificationModel.image != null ? 250 : 100,
        //   maxHeight: widget.notificationModel.image != null ? 350 : 130,
        // ),
        // height: widget.notificationModel.image != null ? 250 : 100,

        margin: EdgeInsets.only(bottom: 5),
        width: double.infinity,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 5, bottom: 5, right: 10),

              // width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.notificationModel.title,
                      style: GlobalStyles.normalStyle.copyWith(
                          color: widget.notificationModel.viewed
                              ? ColorConstants().grey23MBKE
                              : ColorConstants().white1MBKE,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  widget.notificationModel.viewed
                      ? SizedBox()
                      : Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: ColorConstants().yellow2MBKE,
                            shape: BoxShape.circle,
                          ),
                        )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Container(
                // constraints: BoxConstraints(
                //   minHeight: 50,
                //   maxHeight: 100,
                // ),
                width: double.infinity,
                child: Text(
                  widget.notificationModel.content,
                  textAlign: TextAlign.start,
                  style: GlobalStyles.normalStyle.copyWith(
                      color: widget.notificationModel.viewed
                          ? ColorConstants().grey23MBKE
                          : ColorConstants().grey22MBKE,
                      fontSize: 14),
                  overflow: TextOverflow.clip,
                ),
              ),
            ),
            if (widget.notificationModel.image != null) ...[
              SizedBox(
                height: 5,
              ),
              Image.network(
                'https://img.freepik.com/free-vector/realistic-christmas-background-with-beautiful-ornaments_1361-4126.jpg?size=626&ext=jpg',
                fit: BoxFit.fill,
                height: 180,
              ),
            ],
            SizedBox(
              height: 5,
            ),
            SizedBox(
              width: double.infinity,
              child: Text(
                DateFormat('yyyy-MM-dd HH:mm:ss')
                    .format(widget.notificationModel.dateTime),
                overflow: TextOverflow.clip,
                textAlign: TextAlign.left,
                style: TextStyle(
                    color: widget.notificationModel.viewed
                        ? ColorConstants().grey23MBKE
                        : ColorConstants().grey22MBKE,
                    fontSize: 14),
              ),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              height: 0.5,
              width: double.infinity,
              color: ColorConstants().grey24MBKE,
            )
          ],
        ),
      ),
    );
  }
}
