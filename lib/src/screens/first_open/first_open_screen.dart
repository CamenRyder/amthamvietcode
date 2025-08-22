import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/screens/first_open/build_page.dart';
import 'package:msvn/src/screens/onboarding/authentication_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirstOpenScreen extends StatefulWidget {
  @override
  State<FirstOpenScreen> createState() => _FirstOpenScreenState();
}

class _FirstOpenScreenState extends State<FirstOpenScreen> {
  int currentPage = 0;
  PageController pageController = PageController(
    initialPage: 0,
  );
  List<Map<String, String>> data = [
    {
      "title": "Đầu tư dễ dàng",
      "content":
          "Đầu tư vào thị trường tài chính Việt Nam dễ dàng ở bất cứ đâu với dịch vụ của KIS",
      "image": "assets/images/png/onboarding1.png"
    },
    {
      "title": "Bắt kịp xu hướng",
      "content":
          "Cập nhật thông tin thị trường nhanh chóng với hệ thống công cụ hỗ trợ mạnh mẽ.",
      "image": "assets/images/png/onboarding2.png"
    },
    {
      "title": "Tối ưu lợi nhuận",
      "content":
          "Tối ưu lợi nhuận với các dịch vụ và tiện ích tăng thêm của KIS.",
      "image": "assets/images/png/onboarding3.png"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            children: [
              PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                    print(currentPage);
                  });
                },
                itemCount: data.length,
                itemBuilder: (context, index) => BuildPage(
                  content: data[index]["content"]!,
                  title: data[index]["title"]!,
                  pathImage: data[index]["image"]!,
                ),
              ),
              Container(),
              Column(
                children: <Widget>[
                  Expanded(
                    flex: 4,
                    child: Container(),
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 30),
                          padding: EdgeInsets.symmetric(horizontal: 32),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  buildDot(index: 0),
                                  buildDot(index: 1),
                                  buildDot(index: 2),
                                ],
                              ),
                              GestureDetector(
                                onTap: () async {
                                  SharedPreferences pref =
                                      await SharedPreferences.getInstance();
                                  pref.setBool("isOpended", true);
                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              AuthenticationScreen()),
                                      (route) => false);
                                },
                                child: Container(
                                  width: 134,
                                  height: 44,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF393C42),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    "Bắt đầu",
                                    style: GlobalStyles.boldStyle.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector buildDot({int? index}) {
    return GestureDetector(
      onTap: () {},
      child: AnimatedContainer(
        duration: Duration(milliseconds: 500),
        margin: EdgeInsets.only(right: 25),
        child: currentPage == index
            ? SvgPicture.asset("assets/images/svg/dot.svg")
            : SvgPicture.asset("assets/images/svg/roundDot.svg"),
      ),
    );
  }
}
