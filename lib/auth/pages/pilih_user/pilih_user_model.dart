import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pilih_user_widget.dart' show PilihUserWidget;
import 'package:flutter/material.dart';

class PilihUserModel extends FlutterFlowModel<PilihUserWidget> {
  ///  Local state fields for this page.

  List<UserRow> allUser = [];
  void addToAllUser(UserRow item) => allUser.add(item);
  void removeFromAllUser(UserRow item) => allUser.remove(item);
  void removeAtIndexFromAllUser(int index) => allUser.removeAt(index);
  void insertAtIndexInAllUser(int index, UserRow item) =>
      allUser.insert(index, item);
  void updateAllUserAtIndex(int index, Function(UserRow) updateFn) =>
      allUser[index] = updateFn(allUser[index]);

  List<UserRow> searchedUser = [];
  void addToSearchedUser(UserRow item) => searchedUser.add(item);
  void removeFromSearchedUser(UserRow item) => searchedUser.remove(item);
  void removeAtIndexFromSearchedUser(int index) => searchedUser.removeAt(index);
  void insertAtIndexInSearchedUser(int index, UserRow item) =>
      searchedUser.insert(index, item);
  void updateSearchedUserAtIndex(int index, Function(UserRow) updateFn) =>
      searchedUser[index] = updateFn(searchedUser[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in PilihUser widget.
  List<UserRow>? users;
  // State field(s) for TextFieldSearchUserName widget.
  FocusNode? textFieldSearchUserNameFocusNode;
  TextEditingController? textFieldSearchUserNameTextController;
  String? Function(BuildContext, String?)?
      textFieldSearchUserNameTextControllerValidator;
  List<String> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldSearchUserNameFocusNode?.dispose();
    textFieldSearchUserNameTextController?.dispose();
  }
}
