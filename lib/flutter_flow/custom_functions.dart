import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

FFUploadedFile? base64toJpgFile(String base64Img) {
  final bytes = base64Decode(base64Img);
  final file = FFUploadedFile(
    bytes: bytes,
    name: "civic_image.jpg",
  );
  return file;
}

String? extractTagFromJson(String jsonStr) {
  if (jsonStr.trim().isEmpty) return '';

  try {
    final dynamic parsed = jsonDecode(jsonStr);

    // If backend returns just a string, e.g. "Pothole"
    if (parsed is String) return parsed.trim();

    // Check if it's a Map response
    if (parsed is Map) {
      // Normalize keys to lowercase
      final map = <String, dynamic>{};
      for (final entry in parsed.entries) {
        map[entry.key.toString().toLowerCase()] = entry.value;
      }

      // Check for error first (for non-civic images)
      if (map.containsKey('error')) {
        final errorMsg = map['error'];
        if (errorMsg is String && errorMsg.trim().isNotEmpty) {
          // Return a special error indicator that the UI can handle
          return 'ERROR: ${errorMsg.trim()}';
        }
      }

      // Check for category (for civic issues)
      if (map.containsKey('category')) {
        final category = map['category'];
        if (category is String && category.trim().isNotEmpty) {
          return category.trim();
        }
      }

      // Fallback to other possible keys for backward compatibility
      const fallbackKeys = [
        'tag',
        'suggested_category',
        'predicted_tag',
        'label',
        'class',
        'type',
        'name',
        'classification',
        'result',
        'prediction',
      ];

      for (final key in fallbackKeys) {
        if (map.containsKey(key)) {
          final v = map[key];
          if (v is String && v.trim().isNotEmpty) return v.trim();
          if (v is num) return v.toString();
        }
      }
    }

    // Handle array responses
    if (parsed is List && parsed.isNotEmpty) {
      final first = parsed.first;
      if (first is String && first.trim().isNotEmpty) return first.trim();
      if (first is Map) {
        return extractTagFromJson(jsonEncode(first));
      }
    }
  } catch (e) {
    // Fallback regex for malformed JSON
    final categoryPattern = RegExp(
      r'"category"\s*:\s*"([^"]+)"',
      caseSensitive: false,
    );
    final errorPattern = RegExp(
      r'"error"\s*:\s*"([^"]+)"',
      caseSensitive: false,
    );

    // Check for error first
    final errorMatch = errorPattern.firstMatch(jsonStr);
    if (errorMatch != null && errorMatch.group(1) != null) {
      return 'ERROR: ${errorMatch.group(1)!.trim()}';
    }

    // Then check for category
    final categoryMatch = categoryPattern.firstMatch(jsonStr);
    if (categoryMatch != null && categoryMatch.group(1) != null) {
      final s = categoryMatch.group(1)!.trim();
      if (s.isNotEmpty) return s;
    }
  }

  return '';
}

String extractConfidenceFromJson(String json) {
  try {
    final decoded = jsonDecode(json);
    // Handles numeric or string values from the backend.
    final value = decoded['confidence'];
    if (value == null) return '';
    return value.toString();
  } catch (e) {
    return '';
  }
}

double? latFromJson(String jsonStr) {
  try {
    final m = jsonDecode(jsonStr);
    final v = m['latitude'];
    if (v is num) return v.toDouble();
  } catch (_) {}
  return null;
}

double? lngFromJson(String jsonStr) {
  try {
    final m = jsonDecode(jsonStr);
    final v = m['longitude'];
    if (v is num) return v.toDouble();
  } catch (_) {}
  return null;
}
