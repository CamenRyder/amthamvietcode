import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/material.dart';
import 'package:shared/modules/theme/bloc/theme/theme_state.dart';
import 'package:msvn/main.dart';
class ContainerChart extends StatefulWidget {
  const ContainerChart({super.key});

  @override
  State<ContainerChart> createState() => _ContainerChartState();
}

class _ContainerChartState extends State<ContainerChart> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<ThemeBloc, ThemeState>(
      // bloc: themeBloc,
      listener: (BuildContext context, ThemeState state) {},  
    );
  }
}
