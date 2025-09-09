import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _makePhoto = false;
  bool get makePhoto => _makePhoto;
  set makePhoto(bool value) {
    _makePhoto = value;
  }

  String _fileBase64 = '';
  String get fileBase64 => _fileBase64;
  set fileBase64(String value) {
    _fileBase64 = value;
  }

  bool _isUploadingScan = false;
  bool get isUploadingScan => _isUploadingScan;
  set isUploadingScan(bool value) {
    _isUploadingScan = value;
  }

  String _respJson = '';
  String get respJson => _respJson;
  set respJson(String value) {
    _respJson = value;
  }

  String _predictedTag = '';
  String get predictedTag => _predictedTag;
  set predictedTag(String value) {
    _predictedTag = value;
  }

  String _confidenceStr = '';
  String get confidenceStr => _confidenceStr;
  set confidenceStr(String value) {
    _confidenceStr = value;
  }

  String _apiBase = 'https://northern-views-enjoyed-knowing.trycloudflare.com';
  String get apiBase => _apiBase;
  set apiBase(String value) {
    _apiBase = value;
  }

  double _currentLat = 0.0;
  double get currentLat => _currentLat;
  set currentLat(double value) {
    _currentLat = value;
  }

  double _currentLng = 0.0;
  double get currentLng => _currentLng;
  set currentLng(double value) {
    _currentLng = value;
  }
}
