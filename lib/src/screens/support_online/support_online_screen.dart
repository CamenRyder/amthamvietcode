import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:msvn/src/config/color_constants.dart';
import 'package:msvn/src/config/global_style.dart';
import 'package:msvn/src/config/size_screen.dart';
import 'package:msvn/src/screens/support_online/widget/backGround_screen.dart';
import 'package:msvn/src/screens/support_online/widget/child_detail.dart';

class SupportOnlineScreen extends StatefulWidget {
  const SupportOnlineScreen({super.key});

  @override
  State<SupportOnlineScreen> createState() => _SupportOnlineScreenState();
}

class _SupportOnlineScreenState extends State<SupportOnlineScreen> {
  bool _hasCallSupport = true;
  String phoneNumber = "02844555888";
  String email = "e-commerce@maybank-kimeng.com.vn";
  String urlSupport = "https://www.maybank-kimeng.com.vn/kimengportal/";
  @override
  void initState() {
    super.initState();
    // Check for phone call support.
    canLaunchUrl(Uri(scheme: 'tel', path: '123')).then((bool result) {
      setState(() {
        _hasCallSupport = result;
      });
    });
  }

  Future<void> _launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> _sendMail() async {
    String? encodeQueryParameters(Map<String, String> params) {
      return params.entries
          .map((MapEntry<String, String> e) =>
              '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&');
    }

// ···
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      query: encodeQueryParameters(<String, String>{
        'subject': 'Example Subject & Symbols are allowed!',
      }),
    );

    launchUrl(emailLaunchUri);
  }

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
                chiTiet: "(028) 44 555 888",
                icon: Icon(Icons.phone,
                    color: ColorConstants().white1MBKE, size: 20),
                onTap: () {
                  _makePhoneCall(phoneNumber);
                },
              ),
              ChildDetail(
                tieuDe: "Hỗ trợ trực tuyến:",
                chiTiet: urlSupport,
                onTap: () {
                  _launchInBrowser(Uri.parse(urlSupport));
                },
              ),
              ChildDetail(
                tieuDe: "Email đến chúng tôi:",
                chiTiet: "e-commerce@maybank-kimeng.com.vn",
                icon: Icon(
                  Icons.email,
                  color: ColorConstants().white1MBKE,
                  size: 20,
                ),
                onTap: () {
                  _sendMail();
                },
              ),
            ],
          ),
        )
      ],
    );
  }
}
