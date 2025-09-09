// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import '/flutter_flow/flutter_flow_util.dart'; // gives FFAppState()
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

Future<String> submitReport(
  String imageBase64,
  String category,
  double latitude,
  double longitude,
) async {
  // Build URL from App State (you set apiBase earlier)
  final base = FFAppState().apiBase;
  final uri = Uri.parse('$base/report_issue');

  // Convert the base64 image into bytes
  final bytes = base64Decode(imageBase64);

  // multipart/form-data request
  final req = http.MultipartRequest('POST', uri)
    ..fields['category'] = category
    ..fields['latitude'] = latitude.toString()
    ..fields['longitude'] = longitude.toString()
    ..files.add(http.MultipartFile.fromBytes(
      'image', // <-- FastAPI expects this exact name
      bytes,
      filename: 'civic_photo.jpg',
      contentType: MediaType('image', 'jpeg'),
    ));

  final streamed = await req.send();
  final res = await http.Response.fromStream(streamed);

  if (res.statusCode >= 200 && res.statusCode < 300) {
    return res
        .body; // e.g. {"message":"Issue reported successfully!","document_id":"...","image_url":"..."}
  } else {
    throw Exception('submitReport failed: ${res.statusCode} ${res.body}');
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
