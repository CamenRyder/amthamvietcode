// import 'package:flutter/material.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter/src/widgets/placeholder.dart';
// import 'package:msvn/model/sample_view.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';

// class DonutChartTear extends StatefulWidget {
//   const DonutChartTear({super.key});

//   @override
//   State<DonutChartTear> createState() => _DonutChartTearState();
// }

// class _DonutChartTearState extends State<DonutChartTear> {
//   late String _shaderType;
//   List<Color>? colors;
//   List<double>? stops;
//   List<String>? _shader;

//   @override
//   void initState() {
//     _initializeVariables();
//     super.initState();
//   }

//   @override
//   void dispose() {
//     stops!.clear();
//     _shader!.clear();
//     super.dispose();
//   }

//   @override
//   Widget buildSettings(BuildContext context) {
//     final double screenWidth = MediaQuery.of(context).size.width;
//     return StatefulBuilder(
//         builder: (BuildContext context, StateSetter stateSetter) {
//       return ListView(
//         shrinkWrap: true,
//         children: <Widget>[
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: <Widget>[
//               Text('Gradient mode',
//                   softWrap: false,
//                   style: TextStyle(
//                     fontSize: 16,
//                   )),
//               Container(
//                 width: 0.5 * screenWidth,
//                 alignment: Alignment.bottomLeft,
//                 child: DropdownButton<String>(
//                     focusColor: Colors.transparent,
//                     underline:
//                         Container(color: const Color(0xFFBDBDBD), height: 1),
//                     value: _shaderType,
//                     items: _shader!.map((String value) {
//                       return DropdownMenuItem<String>(
//                           value: (value != null) ? value : 'point',
//                           child: Text(value, style: TextStyle()));
//                     }).toList(),
//                     onChanged: (dynamic value) {
//                       setState(() {
//                         onShaderTyeChange(value);
//                         stateSetter(() {});
//                       });
//                     }),
//               )
//             ],
//           ),
//         ],
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return _buildDefaultPieChart();
//   }

//   void _initializeVariables() {
//     colors = const <Color>[
//       Color.fromRGBO(96, 87, 234, 1),
//       Color.fromRGBO(59, 141, 236, 1),
//       Color.fromRGBO(112, 198, 129, 1),
//       Color.fromRGBO(237, 241, 81, 1)
//     ];
//     stops = <double>[0.25, 0.5, 0.75, 1];
//     _shader = <String>['linear', 'sweep', 'radial'].toList();
//     _shaderType = 'sweep';
//   }

//   /// Returns the circular  chart with pie series.
//   SfCircularChart _buildDefaultPieChart() {
//     return SfCircularChart(
//       title: ChartTitle(text: 'Sales by sales person'),
//       legend: Legend(isVisible: false),
//       series: _getDefaultPieSeries(),
//     );
//   }

//   /// Returns the pie series.
//   List<PieSeries<ChartSampleData, String>> _getDefaultPieSeries() {
//     return <PieSeries<ChartSampleData, String>>[
//       PieSeries<ChartSampleData, String>(
//           animationDuration: 0,
//           dataSource: <ChartSampleData>[
//             ChartSampleData(x: 'David', yIndex: 17, text: 'David \n 17%'),
//             ChartSampleData(x: 'Steve', yIndex: 83, text: 'Steve \n 20%'),
//           ],
//           explodeAll: true,
//           explodeOffset: '3%',
//           explode: true,
//           radius: "100",
//           // strokeColor: model.currentThemeData?.brightness == Brightness.light
//           //     ? Colors.black.withOpacity(0.3)
//           //     : Colors.white.withOpacity(0.3),
//           strokeWidth: 1.5,
//           dataLabelSettings: const DataLabelSettings(
//             isVisible: true,
//             textStyle: TextStyle(fontSize: 13, color: Colors.white),
//           ),
//           xValueMapper: (ChartSampleData data, _) => data.x as String,
//           yValueMapper: (ChartSampleData data, _) => data.yIndex,
//           dataLabelMapper: (ChartSampleData data, _) => data.text),
//     ];
//   }

//   dynamic _resolveTransform(Rect bounds, TextDirection textDirection) {
//     final GradientTransform transform = GradientRotation(_degreeToRadian(-90));
//     return transform.transform(bounds, textDirection: textDirection)!.storage;
//   }

//   void onShaderTyeChange(String item) {
//     _shaderType = item;
//     setState(() {
//       if (_shaderType == 'linear') {
//         _shaderType = 'linear';
//       }

//       if (_shaderType == 'radial') {
//         _shaderType = 'radial';
//       }
//       if (_shaderType == 'sweep') {
//         _shaderType = 'sweep';
//       }
//     });
//   }

//   // Convert degree to radian
//   double _degreeToRadian(int deg) => deg * (3.141592653589793 / 180);
// }
