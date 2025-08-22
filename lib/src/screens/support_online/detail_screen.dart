import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';
import 'package:msvn/src/screens/support_online/widget/backGround_screen.dart';
import 'package:msvn/src/screens/support_online/widget/child_detail.dart';

class DeltailScreen extends StatefulWidget {
  const DeltailScreen({super.key});

  @override
  State<DeltailScreen> createState() => _DeltailScreenState();
}

class _DeltailScreenState extends State<DeltailScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackGroundScreen(),
        Scaffold(
          backgroundColor: ColorConstants().transparentMBKE,
          appBar: AppBar(
              backgroundColor: ColorConstants().transparentMBKE,
              title: AutoSizeText('Hỗ trợ khách hàng',
                  style: GlobalStyles.boldStyle
                      .copyWith(fontWeight: FontWeight.bold, fontSize: 18))),
          body: Column(
            children: [
              Container(
                margin: EdgeInsets.all(10),
                height: GetSize().getHeight(context) / 3,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: Image.asset(
                      "assets/images/png/detail_background.png",
                    ).image,
                  ),
                ),
              ),
              ChildDetail(
                  tieuDe: 'Hotline:',
                  chiTiet: "(028) 44 555 888-Ext: 1",
                  icon: Icon(Icons.phone, color: ColorConstants().white1MBKE, size: 20)),
              ChildDetail(
                tieuDe: "Hỗ trợ trực tuyến:",
                chiTiet: "http://www.maybank-kimeng.com.vn\n/kimengportal/",
              ),
              ChildDetail(
                  tieuDe: "Email đến chúng tôi:",
                  chiTiet: "e-commerce@maybank-kimeng.com.vn",
                  icon: Icon(
                    Icons.email,
                    color: ColorConstants().white1MBKE,
                    size: 20,
                  ))
            ],
          ),
        )
      ],
    );
  }
}
