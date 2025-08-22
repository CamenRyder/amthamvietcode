import 'package:flutter/material.dart';
import 'package:msvn/src/screens/beneficiary_information/widget/custom_dropdown.dart';

/// This is search text field class.
class BenefTextField extends StatefulWidget {
  final DropDown dropDown;
  final Function(String) onTextChanged;

  // [searchHintText] is use to show the hint text into the search widget.
  /// by default it is [Search] text.
  final String? searchHintText;

  const BenefTextField({
    required this.dropDown,
    required this.onTextChanged,
    this.searchHintText,
    Key? key,
  }) : super(key: key);

  @override
  State<BenefTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<BenefTextField> {
  final TextEditingController _editingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: TextFormField(
        controller: _editingController,
        cursorColor: Colors.black,
        onChanged: (value) {
          widget.onTextChanged(value);
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: Theme.of(context).shadowColor,
          contentPadding:
              const EdgeInsets.only(left: 0, bottom: 0, top: 0, right: 15),
          hintText: widget.searchHintText,
          border: const OutlineInputBorder(
            borderSide: BorderSide(
              width: 0,
              style: BorderStyle.none,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(8.0),
            ),
          ),
          prefixIcon: const IconButton(
            icon: Icon(Icons.search),
            onPressed: null,
          ),
          suffixIcon: GestureDetector(
            onTap: onClearTap,
            child: const Icon(
              Icons.cancel,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  void onClearTap() {
    widget.onTextChanged("");
    _editingController.clear();
  }
}
