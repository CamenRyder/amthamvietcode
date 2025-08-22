import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:msvn/main.dart';

/// A quick example "keyboard" widget for picking a color.
/// A quick example "keyboard" widget for Numeric.
class NumericKeyboard extends StatelessWidget
    with KeyboardCustomPanelMixin<String>
    implements PreferredSizeWidget {
  final ValueNotifier<String> notifier;
  final FocusNode focusNode;
  final String priceEnd;
  String initValue;
  String marketName;
  NumericKeyboard(
      {Key? key,
      required this.notifier,
      required this.focusNode,
      required this.priceEnd,
      required this.initValue,
      required this.marketName})
      : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(235);
  ScrollController _scrollController =
      new ScrollController(initialScrollOffset: 55);
  String _formatValue(String value) {
    final updatedValue = value;
    return value;
  }

  void _onTapNumber(String value, bool specialNum, BuildContext context) {
    if (initValue != "0") {
      updateValue(_formatValue(initValue));
      initValue = "0";
    }
    if (specialNum) {
      updateValue("");
      final currentValue = notifier.value.replaceAll(".", "");
      final temp = currentValue + value;
      updateValue(_formatValue(temp));
    } else {
      switch (value) {
        case ".":
          if (notifier.value.contains(".")) {
          } else {
            final currentValue = notifier.value.replaceAll(".", "");
            final temp = currentValue + value;
            updateValue(_formatValue(temp));
          }

          break;
        case "Done":
          focusNode.unfocus();

          break;
        case "Xóa":
          updateValue("");
          break;
        case "Xong":
          FocusScope.of(context).unfocus();
          break;
        case "ATO":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "ATC":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "MP":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "MTL":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "MOK":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "MAK":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;
        case "PLO":
          updateValue("");
          final currentValue = notifier.value.replaceAll(".", "");
          final temp = currentValue + value;
          updateValue(_formatValue(temp));
          break;

        default:
          try {
            num.parse(notifier.value);
            if (priceEnd == value) {
              updateValue(_formatValue(priceEnd));
            } else {
              final temp = notifier.value + value;
              updateValue(_formatValue(temp));
            }
          } catch (e) {
            updateValue("");
            final temp = notifier.value + value;
            updateValue(_formatValue(temp));
          }

          break;
      }
    }
  }

  void _onTapBackspace() {
    if (initValue != "0") {
      updateValue(_formatValue(initValue));
      initValue = "0";
    }
    final value = notifier.value;
    // .replaceAll(".", "");
    if (value.length > 0) {
      switch (value) {
        case "ATO":
          updateValue("");
          break;
        case "ATC":
          updateValue("");
          break;
        case "MP":
          updateValue("");
          break;
        case "MTL":
          updateValue("");
          break;
        case "MOK":
          updateValue("");
          break;
        case "MAK":
          updateValue("");
          break;
        case "PLO":
          updateValue("");
          break;
        default:
          final currentValue = notifier.value;
          // .replaceAll(".", "");
          final temp = currentValue.substring(0, currentValue.length - 1);
          updateValue(_formatValue(temp));
      }
    }
  }

  List<Widget> listButton = [];
  @override
  Widget build(BuildContext context) {
    print("size: " + GetSize().getHeight(context).toString());

    List<Widget> aaaa = [
      _buildButton(text: "1", context: context),
      _buildButton(text: "2", context: context),
      _buildButton(text: "3", context: context),
      _buildButton(text: "ATO", context: context),
      _buildButton(text: "ATC", context: context),
      _buildButton(text: "4", context: context),
      _buildButton(text: "5", context: context),
      _buildButton(text: "6", context: context),
      _buildButton(text: "MP", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "7", context: context),
      _buildButton(text: "8", context: context),
      _buildButton(text: "9", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "Xóa", context: context),
      _buildButton(text: ".", context: context),
      _buildButton(text: "0", context: context),
      _buildButton(text: priceEnd, context: context),
      _buildButton(
          icon: Icons.backspace_outlined,
          color: Colors.black,
          context: context),
      _buildButton(
          text: "Xong", color: ColorConstants().mainColor, context: context),
    ];

    List<Widget> bbbb = [
      _buildButton(text: "1", context: context),
      _buildButton(text: "2", context: context),
      _buildButton(text: "3", context: context),
      _buildButton(text: "ATC", context: context),
      _buildButton(text: "MTL", context: context),
      _buildButton(text: "4", context: context),
      _buildButton(text: "5", context: context),
      _buildButton(text: "6", context: context),
      _buildButton(text: "MOK", context: context),
      _buildButton(text: "MAK", context: context),
      _buildButton(text: "7", context: context),
      _buildButton(text: "8", context: context),
      _buildButton(text: "9", context: context),
      _buildButton(text: "PLO", context: context),
      _buildButton(text: "Xóa", context: context),
      _buildButton(text: ".", context: context),
      _buildButton(text: "0", context: context),
      _buildButton(text: priceEnd, specialNum: true, context: context),
      _buildButton(
          icon: Icons.backspace_outlined,
          color: Colors.black,
          context: context),
      _buildButton(
          text: "Xong", color: ColorConstants().mainColor, context: context),
    ];

    List<Widget> cccc = [
      _buildButton(text: "1", context: context),
      _buildButton(text: "2", context: context),
      _buildButton(text: "3", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "4", context: context),
      _buildButton(text: "5", context: context),
      _buildButton(text: "6", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "7", context: context),
      _buildButton(text: "8", context: context),
      _buildButton(text: "9", context: context),
      _buildButton(text: "", context: context),
      _buildButton(text: "Xóa", context: context),
      _buildButton(text: ".", context: context),
      _buildButton(text: "0", context: context),
      _buildButton(text: priceEnd, specialNum: true, context: context),
      _buildButton(
          icon: Icons.backspace_outlined,
          color: Colors.black,
          context: context),
      _buildButton(
          text: "Xong", color: ColorConstants().mainColor, context: context),
    ];

    switch (marketName) {
      case "HSX":
        listButton = aaaa;
        break;
      case "HNX":
        listButton = bbbb;
        break;
      default:
        listButton = cccc;
    }

    return Container(
      color: Color(0xFF313131),
      child: Container(
        padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
        margin: EdgeInsets.only(bottom: 10),
        child: GridView(
            // dragStartBehavior: DragStartBehavior.down,
            controller: _scrollController,
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              childAspectRatio: 1.5,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
            ),
            children: listButton),
      ),
    );
  }
  // Container(
  //       height: 45,
  //       padding: EdgeInsets.only(right: 10),
  //       alignment: Alignment.centerRight,
  //       child: InkWell(
  //         onTap: () => _onTapNumber("Done", false),
  //         child: Text(
  //           "Xong",
  //           style: TextStyle(fontSize: 22, color: Colors.white),
  //         ),
  //       ),
  //     ),

  Widget _buildButton(
      {String? text,
      IconData? icon,
      bool specialNum = false,
      Color? color,
      required BuildContext context}) {
    // notifier.value = initValue;

    return NumericButton(
      text: text,
      icon: icon,
      color: color,
      onTap: () => icon != null
          ? _onTapBackspace()
          : _onTapNumber(text!, specialNum, context),
    );
  }
}

class NumericButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? color;

  const NumericButton({
    Key? key,
    this.text,
    this.onTap,
    this.icon,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(5.0),
      color: Color(0xFF6F6F70),
      elevation: 5,
      child: InkWell(
        onTap: onTap,
        child: FittedBox(
          child: Padding(
            padding: const EdgeInsets.all(3.0),
            child: icon != null
                ? Icon(
                    icon,
                    color: Colors.white,
                    size: 10,
                  )
                : Text(
                    text!,
                    style: TextStyle(
                      color: color ?? Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
