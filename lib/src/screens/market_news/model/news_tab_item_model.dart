import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

class NewsTabItemModel {
  Uint8List? image;
  String? describe;
  String gist;
  String detail;
  DateTime? timeItem;

  NewsTabItemModel({
    this.image,
    this.describe,
    required this.gist,
    required this.detail,
    this.timeItem,
  });
}
