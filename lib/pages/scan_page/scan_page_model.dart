import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/bs_image/bs_image_widget.dart';
import '/pages/scan_info_dialog/scan_info_dialog_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'scan_page_widget.dart' show ScanPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ScanPageModel extends FlutterFlowModel<ScanPageWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? imageFile;

  bool isUploading = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
