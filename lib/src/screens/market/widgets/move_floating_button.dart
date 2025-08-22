// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

class MoveFloatingButton extends StatefulWidget {
  const MoveFloatingButton({super.key});

  @override
  _MoveFloatingButtonState createState() => _MoveFloatingButtonState();
}

class _MoveFloatingButtonState extends State<MoveFloatingButton> {
  var renderOverlay = true;
  var visible = true;
  var switchLabelPosition = false;
  var rmicons = false;
  var closeManually = false;
  var useRAnimation = true;
  var isDialOpen = ValueNotifier<bool>(false);
  var speedDialDirection = SpeedDialDirection.up;
  var buttonSize = const Size(50.0, 50.0);
  var childrenButtonSize = const Size(50.0, 50.0);
  final GlobalKey _floatingKey = GlobalKey();
  bool chatHeadOpened = false;
  bool moving = false;
  Offset floatingLocation = Offset(290, 450);

  // getting size of chat head
  late Size floatingSize = Size(56.0, 56.0);

  // Initial Location of Chat Head

  void getFloatingSize() async {
    floatingLocation = Offset(GetSize().getWidth(context) - 60,
        GetSize().getHeight(context) * 10 / 12);
    setState(() {
      floatingLocation;
    });
  }

  void onDragUpdate(BuildContext context, DragUpdateDetails dragUpdateDetails) {
    setState(() {
      moving = true;
      chatHeadOpened = false;
    });

    // Gesture location on screen
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    final Offset offset = box!.globalToLocal(dragUpdateDetails.localPosition);

    // Screen Area
    final double startX = 0;
    final double endX = context.size!.width - floatingSize.width;
    final double startY = MediaQuery.of(context).padding.top;
    final double endY = context.size!.height - floatingSize.height;

    // Make sure the widget floats within screen area and keep updating its position, if changed
    if (startX < offset.dx && offset.dx < endX) {
      if (startY < offset.dy && offset.dy < endY) {
        setState(() {
          floatingLocation = Offset(offset.dx, offset.dy);
        });
      }
    }
  }

  void onDragEnd(BuildContext context, DragEndDetails dragEndDetails) {
    setState(() {
      moving = false;
    });
    // Make sure to set the widget on left or right of the screen
    final double pointX = context.size!.width / 2;
    final double pointY = context.size!.height / 2;

    if ((floatingLocation.dx + floatingSize.width / 2) < pointX) {
      setState(() {
        floatingLocation = Offset(0, floatingLocation.dy);
      });
    } else {
      setState(() {
        if (!chatHeadOpened) {
          floatingLocation = Offset(
              context.size!.width - floatingSize.width, floatingLocation.dy);
        } else {
          floatingLocation =
              Offset(context.size!.width * 0.35, floatingLocation.dy);
        }
      });
    }
    if ((floatingLocation.dx + floatingSize.width / 2) < pointX) {
      setState(() {
        floatingLocation = Offset(0, floatingLocation.dy);
      });
    } else {
      setState(() {
        if (!chatHeadOpened) {
          floatingLocation = Offset(
              context.size!.width - floatingSize.width, floatingLocation.dy);
        } else {
          floatingLocation =
              Offset(context.size!.width * 0.35, floatingLocation.dy);
        }
      });
    }
    if ((floatingLocation.dy + floatingSize.height / 2) < pointY) {
      setState(() {
        speedDialDirection = SpeedDialDirection.down;
      });
    } else {
      setState(() {
        speedDialDirection = SpeedDialDirection.up;
      });
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance
        .addPostFrameCallback((timeStamp) => getFloatingSize());

    // floatingLocation = Offset(
    //     GetSize().getWidth(context) - 50, GetSize().get(context) - 50);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (DragUpdateDetails details) =>
          onDragUpdate(context, details),
      onHorizontalDragUpdate: (DragUpdateDetails details) =>
          onDragUpdate(context, details),
      onVerticalDragEnd: (DragEndDetails details) =>
          onDragEnd(context, details),
      onHorizontalDragEnd: (DragEndDetails details) =>
          onDragEnd(context, details),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: Duration(milliseconds: 100),
            left: floatingLocation.dx,
            top: floatingLocation.dy,
            child: chatHead(),
          ),
        ],
      ),
    );
  }

  Widget chatHead() {
    return SpeedDial(
      overlayOpacity: 0.1,
      // animatedIcon: AnimatedIcons.menu_close,
      // animatedIconTheme: IconThemeData(size: 22.0),
      // / This is ignored if animatedIcon is non null
      // child: Text("open"),
      // activeChild: Text("close"),
      child: SvgPicture.asset("assets/images/svg/add_to_cart_icon.svg",
          height: 21),
      activeIcon: Icons.close,
      spacing: 3, visible: true,
      openCloseDial: isDialOpen,
      backgroundColor:
          moving ? Color.fromRGBO(254, 207, 0, 0.7) : Color(0xFFFECF00),
      childPadding: const EdgeInsets.all(5),
      spaceBetweenChildren: 4,

      buttonSize:
          buttonSize, // it's the SpeedDial size which defaults to 56 itself
      // iconTheme: IconThemeData(size: 22),
      // label:
      //     extend ? const Text("Open") : null, // The label of the main button.
      // /// The active label of the main button, Defaults to label if not specified.
      // activeLabel: extend ? const Text("Close") : null,

      /// Transition Builder between label and activeLabel, defaults to FadeTransition.
      // labelTransitionBuilder: (widget, animation) => ScaleTransition(scale: animation,child: widget),
      /// The below button size defaults to 56 itself, its the SpeedDial childrens size
      childrenButtonSize: childrenButtonSize,

      direction: speedDialDirection,
      switchLabelPosition: switchLabelPosition,

      /// If true user is forced to close dial manually
      closeManually: closeManually,

      /// If false, backgroundOverlay will not be rendered.
      renderOverlay: renderOverlay,
      // overlayColor: Colors.black,
      // overlayOpacity: 0.5,
      onOpen: () => debugPrint('OPENING DIAL'),
      onClose: () => debugPrint('DIAL CLOSED'),
      useRotationAnimation: useRAnimation,
      // tooltip: 'Open Speed Dial',
      // heroTag: 'speed-dial-hero-tag',
      // foregroundColor: Colors.black,
      // backgroundColor: Colors.white,
      // activeForegroundColor: Colors.red,
      // activeBackgroundColor: Colors.blue,
      elevation: 8.0,
      animationCurve: Curves.elasticInOut,
      isOpenOnStart: false,
      animationDuration: const Duration(milliseconds: 500),
      shape: const StadiumBorder(),
      // childMargin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      children: [
        SpeedDialChild(
          child: !rmicons ? const Icon(Icons.accessibility) : null,
          backgroundColor: ColorConstants().red1MBKE,
          foregroundColor: ColorConstants().white1MBKE,
          // label: 'First',
          onTap: () => setState(() => rmicons = !rmicons),
          onLongPress: () => debugPrint('FIRST CHILD LONG PRESS'),
        ),
        SpeedDialChild(
          child: !rmicons ? const Icon(Icons.brush) : null,
          backgroundColor: ColorConstants().red1MBKE,
          foregroundColor: ColorConstants().white1MBKE,
          // label: 'Second',
          onTap: () => debugPrint('SECOND CHILD'),
        ),
        SpeedDialChild(
          child: !rmicons ? const Icon(Icons.margin) : null,
          backgroundColor: Colors.indigo,
          foregroundColor: ColorConstants().white1MBKE,
          // label: 'Show Snackbar',
          visible: true,
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
            ("Third Child Pressed"),
            style: GlobalStyles.boldStyle,
          ))),
          onLongPress: () => debugPrint('THIRD CHILD LONG PRESS'),
        ),
      ],
    );

    // Column(
    //   crossAxisAlignment: CrossAxisAlignment.end,
    //   children: [
    //     Row(
    //       children: [
    //         chatHeadOpened
    //             ? ChatHeadBtn(
    //                 iconData: Icons.play_arrow_rounded,
    //                 iconSize: MediaQuery.of(context).size.height * 0.08,
    //               )
    //             : Container(),
    //         chatHeadOpened
    //             ? SizedBox(
    //                 width: 10,
    //               )
    //             : SizedBox(),
    //         chatHeadOpened
    //             ? ChatHeadBtn(
    //                 iconData: Icons.message_rounded,
    //                 iconSize: MediaQuery.of(context).size.height * 0.055,
    //               )
    //             : Container(),
    //         chatHeadOpened
    //             ? SizedBox(
    //                 width: 10,
    //               )
    //             : SizedBox(),
    //         GestureDetector(
    //           key: _floatingKey,
    //           onTap: () {
    //             Navigator.push(context,
    //                 MaterialPageRoute(builder: (context) => const Popup()));
    //           },
    //           child: Container(
    //             height: 70,
    //             width: 70,
    //             decoration: BoxDecoration(
    //                 borderRadius: BorderRadius.circular(360.0),
    //                 color: Color(0xff4267B2),
    //                 boxShadow: [
    //                   BoxShadow(
    //                     color: Colors.black26,
    //                     blurRadius: 8.0,
    //                   )
    //                 ]),
    //             child: Opacity(
    //               opacity: moving ? 0.3 : 1,
    //               child: CircleAvatar(
    //                 backgroundImage: AssetImage('assets/hamza.jpeg'),
    //               ),
    //             ),
    //           ),
    //         )
    //       ],
    //     ),
    //     chatHeadOpened ? ChatHeadBody() : Container()
    //   ],
    // );
  }
}
