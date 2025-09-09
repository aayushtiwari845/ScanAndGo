import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_swipeable_stack.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'forum_page_widget.dart' show ForumPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ForumPageModel extends FlutterFlowModel<ForumPageWidget> {
  ///  Local state fields for this page.

  List<dynamic> feed = [];
  void addToFeed(dynamic item) => feed.add(item);
  void removeFromFeed(dynamic item) => feed.remove(item);
  void removeAtIndexFromFeed(int index) => feed.removeAt(index);
  void insertAtIndexInFeed(int index, dynamic item) => feed.insert(index, item);
  void updateFeedAtIndex(int index, Function(dynamic) updateFn) =>
      feed[index] = updateFn(feed[index]);

  List<dynamic> refill = [];
  void addToRefill(dynamic item) => refill.add(item);
  void removeFromRefill(dynamic item) => refill.remove(item);
  void removeAtIndexFromRefill(int index) => refill.removeAt(index);
  void insertAtIndexInRefill(int index, dynamic item) =>
      refill.insert(index, item);
  void updateRefillAtIndex(int index, Function(dynamic) updateFn) =>
      refill[index] = updateFn(refill[index]);

  List<String> likedIds = [];
  void addToLikedIds(String item) => likedIds.add(item);
  void removeFromLikedIds(String item) => likedIds.remove(item);
  void removeAtIndexFromLikedIds(int index) => likedIds.removeAt(index);
  void insertAtIndexInLikedIds(int index, String item) =>
      likedIds.insert(index, item);
  void updateLikedIdsAtIndex(int index, Function(String) updateFn) =>
      likedIds[index] = updateFn(likedIds[index]);

  List<String> verifiedIds = [];
  void addToVerifiedIds(String item) => verifiedIds.add(item);
  void removeFromVerifiedIds(String item) => verifiedIds.remove(item);
  void removeAtIndexFromVerifiedIds(int index) => verifiedIds.removeAt(index);
  void insertAtIndexInVerifiedIds(int index, String item) =>
      verifiedIds.insert(index, item);
  void updateVerifiedIdsAtIndex(int index, Function(String) updateFn) =>
      verifiedIds[index] = updateFn(verifiedIds[index]);

  List<String> skippedIds = [];
  void addToSkippedIds(String item) => skippedIds.add(item);
  void removeFromSkippedIds(String item) => skippedIds.remove(item);
  void removeAtIndexFromSkippedIds(int index) => skippedIds.removeAt(index);
  void insertAtIndexInSkippedIds(int index, String item) =>
      skippedIds.insert(index, item);
  void updateSkippedIdsAtIndex(int index, Function(String) updateFn) =>
      skippedIds[index] = updateFn(skippedIds[index]);

  dynamic commentsByPost;

  bool isLoading = false;

  String selectedCategory = '\"All\"';

  ///  State fields for stateful widgets in this page.

  // State field(s) for categoryChips widget.
  FormFieldController<List<String>>? categoryChipsValueController;
  String? get categoryChipsValue =>
      categoryChipsValueController?.value?.firstOrNull;
  set categoryChipsValue(String? val) =>
      categoryChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for feedStack widget.
  late CardSwiperController feedStackController;

  @override
  void initState(BuildContext context) {
    feedStackController = CardSwiperController();
  }

  @override
  void dispose() {}
}
