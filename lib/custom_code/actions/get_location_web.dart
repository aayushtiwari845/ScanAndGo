// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';
import 'package:web/web.dart' as web;

/// Returns JSON: {"latitude": ..., "longitude": ..., "accuracy": ...}
Future<String> getLocationWeb() async {
  final geo = web.window.navigator.geolocation;
  if (geo == null) {
    throw Exception('Geolocation not supported in this browser.');
  }

  final completer = Completer<String>();

  geo.getCurrentPosition(
    // success callback
    ((web.GeolocationPosition pos) {
      final c = pos.coords;
      completer.complete(jsonEncode({
        'latitude': c.latitude,
        'longitude': c.longitude,
        'accuracy': c.accuracy,
        'altitude': c.altitude,
        'heading': c.heading,
        'speed': c.speed,
        'timestamp': pos.timestamp,
      }));
    }).toJS,
    // error callback
    ((web.GeolocationPositionError e) {
      completer.completeError(
        Exception('Geolocation error: ${e.message} (code ${e.code})'),
      );
    }).toJS,
    // options
    web.PositionOptions(
      enableHighAccuracy: true,
      timeout: 10000, // ms
      maximumAge: 0,
    ),
  );

  return completer.future;
}
