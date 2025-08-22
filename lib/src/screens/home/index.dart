// home screen contents
import 'package:msvn/src/config/code_error/res_code.dart';
import 'package:msvn/src/config/image_constants.dart';
import 'package:msvn/src/config/string_constants.dart' as string_constants;
import 'package:msvn/src/screens/home/github_repo_list_screen.dart';
import 'package:msvn/src/screens/place_order/widget/dialog_custom.dart';
import 'package:msvn/src/utils/app_state_notifier.dart';
import 'package:msvn/src/widgets/cache_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/show_toar_custom.dart';
import 'package:provider/provider.dart';
import 'package:shared/main.dart';

class HomeScreen1 extends StatelessWidget {
  // ignore: close_sinks
  final AuthenticationBloc authenticationBloc =
      AuthenticationBlocController().authenticationBloc;

  @override
  Widget build(BuildContext context) {
    authenticationBloc.add(AuthenticationGetUser());
    return WillPopScope(
      onWillPop: () async => false,
      // child: Container(),
      child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        bloc: authenticationBloc,
        builder: (BuildContext context, AuthenticationState state) {
          if (state is AuthenticationGetUserDone) {
            return Scaffold(
              appBar: AppBar(
                centerTitle: true,
                title: Text(
                  string_constants.app_bar_title,
                  style: GlobalStyles.boldStyle.copyWith(), //Hien
                ),
                actions: [
                  IconButton(
                      icon: Icon(Icons.logout),
                      onPressed: () {
                        authenticationBloc.add(AuthenticationLogOut());
                      }),
                ],
              ),
              // body: GithubRepoListScreen(),
              drawer: Drawer(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: <Widget>[
                    DrawerHeader(
                      // ignore: sort_child_properties_last
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    color: ColorConstants().white1MBKE),
                                child: CachedImage(
                                  imageUrl:
                                      // state.currentUserData.data?.avatar ??
                                      "",
                                  fit: BoxFit.fitWidth,
                                  errorWidget: Image.network(
                                    AllImages().kDefaultImage,
                                  ),
                                  width: 80,
                                  height: 80,
                                  placeholder:
                                      const CircularProgressIndicator(),
                                ),
                              ),
                              Switch(
                                value: isDarkMode,
                                onChanged: (value) {
                                  Provider.of<AppStateNotifier>(context,
                                          listen: false)
                                      .updateTheme(value);
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).dividerColor,
                      ),
                    ),
                    ListTile(
                      title: Text(
                          '{state.currentUserData.data?.firstName} {state.currentUserData.data?.lastName}',
                          style: Theme.of(context).textTheme.labelMedium),
                    ),
                    ListTile(
                      title: Text(' state.currentUserData.data?.email ?? ""',
                          style: Theme.of(context).textTheme.labelMedium),
                    ),
                    ListTile(
                      title: Text('state.currentUserData.ad?.company ?? ""',
                          style: Theme.of(context).textTheme.labelMedium),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is AuthenticationError) {
            //mẫu error
            if (state.retcode == null) {
              showErrorDialog(context, getCodeECS(int.parse(state.message!)),
                  () {
                Navigator.pop(context);
              });
            } else {
              showErrorDialog(context, getCodeECS(int.parse(state.retcode!)),
                  () {
                Navigator.pop(context);
              });
            }
          }
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        },
      ),
    );
  }
}
