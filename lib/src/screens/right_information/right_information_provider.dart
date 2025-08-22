import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';

import 'right_information_screen.dart';

class RightInformationProvider extends StatefulWidget {
  const RightInformationProvider({super.key});

  @override
  State<RightInformationProvider> createState() => _RightInformationProviderState();
}

class _RightInformationProviderState extends State<RightInformationProvider> {
  @override
  Widget build(BuildContext context) {
    return const RightInformationScreen();
  }
}