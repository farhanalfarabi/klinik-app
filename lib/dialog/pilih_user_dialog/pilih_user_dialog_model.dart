import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pilih_user_dialog_widget.dart' show PilihUserDialogWidget;
import 'package:flutter/material.dart';

class PilihUserDialogModel extends FlutterFlowModel<PilihUserDialogWidget> {
  ///  Local state fields for this component.

  List<UserRow> allUsers = [];
  void addToAllUsers(UserRow item) => allUsers.add(item);
  void removeFromAllUsers(UserRow item) => allUsers.remove(item);
  void removeAtIndexFromAllUsers(int index) => allUsers.removeAt(index);
  void insertAtIndexInAllUsers(int index, UserRow item) =>
      allUsers.insert(index, item);
  void updateAllUsersAtIndex(int index, Function(UserRow) updateFn) =>
      allUsers[index] = updateFn(allUsers[index]);

  List<UserRow> searchedUser = [];
  void addToSearchedUser(UserRow item) => searchedUser.add(item);
  void removeFromSearchedUser(UserRow item) => searchedUser.remove(item);
  void removeAtIndexFromSearchedUser(int index) => searchedUser.removeAt(index);
  void insertAtIndexInSearchedUser(int index, UserRow item) =>
      searchedUser.insert(index, item);
  void updateSearchedUserAtIndex(int index, Function(UserRow) updateFn) =>
      searchedUser[index] = updateFn(searchedUser[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in PilihUserDialog widget.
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
