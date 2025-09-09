import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'create_post_widget.dart' show CreatePostWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreatePostModel extends FlutterFlowModel<CreatePostWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getLocationWeb] action in createPost widget.
  String? locJson;
  // State field(s) for issueTF widget.
  FocusNode? issueTFFocusNode;
  TextEditingController? issueTFTextController;
  String? Function(BuildContext, String?)? issueTFTextControllerValidator;
  // State field(s) for descriptionTF widget.
  FocusNode? descriptionTFFocusNode;
  TextEditingController? descriptionTFTextController;
  String? Function(BuildContext, String?)? descriptionTFTextControllerValidator;
  // State field(s) for tagsTF widget.
  FocusNode? tagsTFFocusNode;
  TextEditingController? tagsTFTextController;
  String? Function(BuildContext, String?)? tagsTFTextControllerValidator;
  // State field(s) for locationTF widget.
  FocusNode? locationTFFocusNode;
  TextEditingController? locationTFTextController;
  String? Function(BuildContext, String?)? locationTFTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    issueTFFocusNode?.dispose();
    issueTFTextController?.dispose();

    descriptionTFFocusNode?.dispose();
    descriptionTFTextController?.dispose();

    tagsTFFocusNode?.dispose();
    tagsTFTextController?.dispose();

    locationTFFocusNode?.dispose();
    locationTFTextController?.dispose();
  }
}
