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
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

Future<String> uploadImageBase64(String imageBase64) async {
  final base = FFAppState().apiBase;
  final uri = Uri.parse('$base/suggest_category'); // replace with your URL

  final bytes = base64Decode(imageBase64);

  final request = http.MultipartRequest('POST', uri)
    ..files.add(
      http.MultipartFile.fromBytes(
        'image',
        bytes,
        filename: 'civic_photo.jpg',
        contentType: MediaType('image', 'jpeg'),
      ),
    );

  final streamed = await request.send();
  final response = await http.Response.fromStream(streamed);

  if (response.statusCode >= 200 && response.statusCode < 300) {
    return response.body; // raw JSON string
  } else {
    throw Exception(
        'Upload failed: ${response.statusCode} ${response.reasonPhrase}\n${response.body}');
  }
}
// END CUSTOM ACTION

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
