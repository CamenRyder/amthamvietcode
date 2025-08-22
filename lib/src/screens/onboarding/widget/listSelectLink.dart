import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

List<String> listURL = [
  "https://apiapp.yuanta.com.vn/api",
  "http://tradeapi-uat.ysvn.com.vn:8184/api/",
  // "https://apiapp.yuanta.com.vn/api",
  "https://mapiscc.ketrade.com.vn/api/",
  "http://newcore.mapi.ysvn.com.vn:9001/api/",
  "https://mapidev.bvsc.com.vn/api/"
  // "https://streaming-api.hsc.com.vn/api",
  // "snapshot": "https://xsnapuat.bvsc.com.vn/api",
  // "https://reqres.in/api",
  // "https://newsnapshot.yuanta.com.vn/api"
];

class ListSelectLink extends StatefulWidget {
  Function(String) onChanged;
  ListSelectLink({super.key, required this.onChanged});

  @override
  State<ListSelectLink> createState() => _ListSelectLinkState();
}

class _ListSelectLinkState extends State<ListSelectLink> {
  Future<String> getUrl() async {
    final SharedPreferences sharedPreferences = await prefs;

    String link = sharedPreferences.getString('linkURL') ??
        "https://apiapp.yuanta.com.vn/api";
    widget.onChanged(link);
    return link;
  }

  String link = "";
  TextEditingController textEditingController = new TextEditingController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
        future: getUrl(),
        builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
          if (snapshot.hasData) {
            print("linkkk: " + snapshot.data.toString());
            link = snapshot.data ?? "https://apiapp.yuanta.com.vn/api";

            for (int i = 0; i < listURL.length; i++) {
              if (link == listURL[i]) {
                // widget.onChanged(link);
                index = i;
              }
            }
          }

          return SizedBox(
              height: 400,
              child: MyWidget(
                index: index,
                link: link,
                onChanged: widget.onChanged,
              ));
        });
  }
}

class MyWidget extends StatefulWidget {
  int index;
  Function onChanged;
  String link;
  MyWidget(
      {super.key,
      required this.index,
      required this.onChanged,
      required this.link});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CheckboxListTile(
            checkColor: ColorConstants.yellow2MBKED,
            activeColor: ColorConstants.darkScaffoldBackgroundColor,
            title: Text(listURL[0]),
            value: widget.index == 0 ? true : false,
            onChanged: (bool? value) {
              setState(() {
                widget.onChanged(listURL[0]);
                widget.index = 0;
                // timeDilation = value! ? 10.0 : 1.0;
              });
              Navigator.pop(context);
            },
          ),
          CheckboxListTile(
            checkColor: ColorConstants.yellow2MBKED,
            activeColor: ColorConstants.darkScaffoldBackgroundColor,
            title: Text(listURL[1]),
            value: widget.index == 1 ? true : false,
            onChanged: (bool? value) {
              // timeDilation = value! ? 10.0 : 1.0;
              setState(() {
                widget.onChanged(listURL[1]);
                widget.index = 1;
              });
              Navigator.pop(context);
            },
          ),
          CheckboxListTile(
            checkColor: ColorConstants.yellow2MBKED,
            activeColor: ColorConstants.darkScaffoldBackgroundColor,
            title: Text(listURL[2]),
            value: widget.index == 2 ? true : false,
            onChanged: (bool? value) {
              setState(() {
                widget.onChanged(listURL[2]);
                widget.index = 2;
              });
              Navigator.pop(context);
              // timeDilation = value! ? 10.0 : 1.0;
            },
          ),

          CheckboxListTile(
            checkColor: ColorConstants.yellow2MBKED,
            activeColor: ColorConstants.darkScaffoldBackgroundColor,
            title: Text(listURL[3]),
            value: widget.index == 3 ? true : false,
            onChanged: (bool? value) {
              setState(() {
                widget.onChanged(listURL[3]);
                widget.index = 3;
              });
              Navigator.pop(context);
              // timeDilation = value! ? 10.0 : 1.0;
            },
          ),
          CheckboxListTile(
            checkColor: ColorConstants.yellow2MBKED,
            activeColor: ColorConstants.darkScaffoldBackgroundColor,
            title: Text(listURL[4]),
            value: widget.index == 4 ? true : false,
            onChanged: (bool? value) {
              setState(() {
                widget.onChanged(listURL[4]);
                widget.index = 3;
              });
              Navigator.pop(context);
              // timeDilation = value! ? 10.0 : 1.0;
            },
          ),

          // CheckboxListTile(
          //   checkColor: ColorConstants.yellow2MBKED,
          //   act
          //iveColor: ColorConstants.darkScaffoldBackgroundColor,
          //   title: Text(listURL[5]),
          //   value: index == 5 ? true : false,
          //   onChanged: (bool? value) {
          //     setState(() {
          //       // timeDilation = value! ? 10.0 : 1.0;
          //       setState(() {
          //         widget.onChanged(listURL[5]);
          //         index = 5;
          //       });
          //     });
          //   },
          // ),

          // CheckboxListTile(
          //   checkColor: ColorConstants.yellow2MBKED,
          //   activeColor: ColorConstants.darkScaffoldBackgroundColor,
          //   title: Text(listURL[6]),
          //   value: index == 6 ? true : false,
          //   onChanged: (bool? value) {
          //     setState(() {
          //       setState(() {
          //         widget.onChanged(listURL[6]);
          //         index = 6;
          //       });
          //       // timeDilation = value! ? 10.0 : 1.0;
          //     });
          //   },
          // ),
          // CheckboxListTile(
          //   checkColor: ColorConstants.yellow2MBKED,
          //   activeColor: ColorConstants.darkScaffoldBackgroundColor,
          //   title: Text(listURL[7]),
          //   value: index == 7 ? true : false,
          //   onChanged: (bool? value) {
          //     setState(() {
          //       // timeDilation = value! ? 10.0 : 1.0;
          //       setState(() {
          //         widget.onChanged(listURL[7]);
          //         index = 7;
          //       });
          //     });
          //   },
          // ),
        ],
      ),
    );
  }
}
