import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msvn/src/widgets/dialog/dialog_custom_fomt.dart';
import 'package:msvn/src/widgets/dialog/dialog_noti_close.dart';
import 'package:pull_down_button/pull_down_button.dart';
import 'package:shared/modules/language/bloc/language/language_bloc_public.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:msvn/main.dart';

class languageIcon {
  String item;
  String icon;
  languageIcon({required this.item, required this.icon});
}

List<languageIcon> items = [
  languageIcon(item: "Tiếng Việt", icon: "VN_location.png"),
  languageIcon(item: "Tiếng Anh", icon: "EN_location.png"),
];

class IconLanguage extends StatefulWidget {
  Color color;
  bool blackFont;
  IconLanguage({Key? key, this.blackFont = false, this.color = Colors.white})
      : super(key: key);

  @override
  State<IconLanguage> createState() => _IconLanguageState();
}

class _IconLanguageState extends State<IconLanguage> {
  // void action() async {
  //   setState(() {});
  // }

  // void action2() {
  //   select = 1;
  // }

  getlanguage() async {
    final SharedPreferences sharedPreferences = await prefs;
    try {
      String saveLoginLanguage =
          sharedPreferences.getString("language") ?? "EN";
      switch (saveLoginLanguage) {
        case "VI":
          select = 0;
          break;
        case "EN":
          select = 1;
          break;
        default:
          select = 0;
      }
    } catch (e) {
      select = 0;
    }
    setState(() {
      select;
    });
  }

  late LanguageBloc languageBloc;
  @override
  void initState() {
    languageBloc = LanguageBlocController().languageBloc;
    getlanguage();
    super.initState();
  }

  changeLanguage() async {
    final SharedPreferences sharedPreferences = await prefs;
  }

  languageIcon? selectedValue = items[0];
  int select = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: PullDownButton(
        itemBuilder: (context) => [
          PullDownMenuTitle(title: Text(LocaleKeys.language.tr())),
          // const PullDownMenuDivider(),
          PullDownMenuItem.selectable(
            title: LocaleKeys.vietnamese.tr(),
            selected: select == 0 ? true : false,
            onTap: () async {
              if (select != 0) {
                dialogCustomFomt(
                    context,
                    null,
                    LocaleKeys.confirmation_change_language.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
                      height: 50,
                      child: Center(
                          child: Text(
                        LocaleKeys.do_you_want_to_use.tr() +
                            " " +
                            LocaleKeys.vietnamese.tr() +
                            "?",
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.center,
                        style: GlobalStyles.normalStyle.copyWith(
                            fontSize: 12, color: ColorConstants().grey6MBKE),
                      )),
                    ), () async {
                  Navigator.pop(context);
                  languageBloc.add(ChangeLanguage(language: "VI"));
                  await context.setLocale(const Locale('vi'));
                  setState(() {
                    select = 0;
                  });
                  if (select == 0) {
                    dialogNotification(
                        context,
                        LocaleKeys.notification.tr(),
                        Container(
                          padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
                          height: 50,
                          child: Center(
                            child: Text(
                              LocaleKeys.successful_language_change.tr(),
                              overflow: TextOverflow.clip,
                              textAlign: TextAlign.center,
                              style: GlobalStyles.normalStyle.copyWith(
                                  fontSize: 12,
                                  color: ColorConstants().grey6MBKE),
                            ),
                          ),
                        ),
                        null,
                        true);
                  }
                });
              }
            },
            iconWidget: Image.asset(
              "assets/images/png/VN_location.png",
              height: 25,
              // color: widget.color,
              width: 25,
            ),
          ),
          // const PullDownMenuDivider(),
          PullDownMenuItem.selectable(
            title: LocaleKeys.english.tr(),
            selected: select == 1 ? true : false,
            onTap: () async {
              if (select != 1) {
                dialogCustomFomt(
                    context,
                    null,
                    LocaleKeys.confirmation_change_language.tr(),
                    Container(
                      padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
                      height: 50,
                      child: Center(
                        child: Text(
                          LocaleKeys.do_you_want_to_use.tr() +
                              " " +
                              LocaleKeys.english.tr() +
                              "?",
                          overflow: TextOverflow.clip,
                          textAlign: TextAlign.center,
                          style: GlobalStyles.normalStyle.copyWith(
                              fontSize: 12, color: ColorConstants().grey6MBKE),
                        ),
                      ),
                    ), () async {
                  Navigator.pop(context);
                  languageBloc.add(ChangeLanguage(language: "EN"));
                  await context.setLocale(const Locale('en'));
                  setState(() {
                    select = 1;
                  });
                  if (select == 1) {
                    dialogNotification(
                        context,
                        LocaleKeys.notification.tr(),
                        Container(
                          padding: EdgeInsets.fromLTRB(15, 10, 15, 0),
                          height: 50,
                          child: Center(
                            child: Text(
                              LocaleKeys.successful_language_change.tr(),
                              overflow: TextOverflow.clip,
                              textAlign: TextAlign.center,
                              style: GlobalStyles.normalStyle.copyWith(
                                  fontSize: 12,
                                  color: ColorConstants().grey6MBKE),
                            ),
                          ),
                        ),
                        null,
                        true);
                  }
                });
              }
            },
            iconWidget: Image.asset(
              "assets/images/png/EN_location.png",
              height: 25,
              width: 25,
              // color: widget.color,
            ),
          ),
          // const PullDownMenuDivider.large(),
        ],
        position: PullDownMenuPosition.automatic,
        buttonBuilder: (context, showMenu) => CupertinoButton(
          onPressed: showMenu,
          padding: EdgeInsets.zero,
          child: Image.asset(
            "assets/images/png/" + items[select].icon,
            height: 25,
            width: 25,
            // color: widget.color,
          ),
        ),
      ),
    );
  }
}
