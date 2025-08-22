import 'package:flutter/material.dart';
import 'package:msvn/src/utils/app_state_notifier.dart';
import 'package:provider/provider.dart';
import 'package:shared/modules/theme/bloc/bloc_controller.dart';
import 'package:shared/modules/theme/bloc/theme/theme_bloc_public.dart';
import 'package:msvn/main.dart';

class IconThemeForm extends StatefulWidget {
  const IconThemeForm({super.key});

  @override
  State<IconThemeForm> createState() => _IconThemeFormState();
}

class _IconThemeFormState extends State<IconThemeForm> {
  late ThemeBloc themeBloc;
  @override
  void initState() {
    // TODO: implement initState
    themeBloc = ThemeBlocController().themeBloc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
        bloc: themeBloc,
        builder: (context, snapshot) {
          return InkWell(
            onTap: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
              Provider.of<AppStateNotifier>(context, listen: false)
                  .updateTheme(isDarkMode);
              themeBloc.add(ChangeTheme(isDark: isDarkMode));
            },
            child: isDarkMode
                ? SvgPicture.asset(
                    'assets/images/svg/light_mode_icon.svg',
                    color: Theme.of(context).primaryColorDark,
                    // color: ColorConstants().white1MBKE,
                    height: 25,
                    width: 25,
                  )
                : SvgPicture.asset(
                    'assets/images/svg/dartmode_icon.svg',
                    color: Theme.of(context).primaryColorDark,
                    // color: ColorConstants().white1MBKE,
                    height: 25,
                    width: 25,
                  ),
          );
        });
  }
}
