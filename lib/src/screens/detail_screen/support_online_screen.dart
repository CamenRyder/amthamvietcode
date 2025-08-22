
import 'package:flutter/material.dart';
import 'package:msvn/src/screens/detail_screen/widget/backGround_screen.dart';
import 'package:msvn/src/screens/detail_screen/widget/child_detail.dart';
import 'package:msvn/main.dart';
class SupportOnlineScreen extends StatefulWidget {
  const SupportOnlineScreen({super.key});

  @override
  State<SupportOnlineScreen> createState() => _SupportOnlineScreenState();
}

class _SupportOnlineScreenState extends State<SupportOnlineScreen> {  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackGroundScreen(),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
              backgroundColor: Colors.transparent,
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
                  icon: Icon(Icons.phone, color: Colors.white, size: 20)),
              ChildDetail(
                tieuDe: "Hỗ trợ trực tuyến:",
                chiTiet: "http://www.maybank-kimeng.com.vn\n/kimengportal/",
              ),
              ChildDetail(
                  tieuDe: "Email đến chúng tôi:",
                  chiTiet: "e-commerce@maybank-kimeng.com.vn",
                  icon: Icon(
                    Icons.email,
                    color: Colors.white,
                    size: 20,
                  ))
            ],
          ),
        )
      ],
    );
  }
}
