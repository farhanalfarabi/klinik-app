import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'register_page_widget.dart' show RegisterPageWidget;
import 'package:flutter/material.dart';

class RegisterPageModel extends FlutterFlowModel<RegisterPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldNamaRegis widget.
  FocusNode? textFieldNamaRegisFocusNode;
  TextEditingController? textFieldNamaRegisTextController;
  String? Function(BuildContext, String?)?
      textFieldNamaRegisTextControllerValidator;
  String? _textFieldNamaRegisTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'name is required';
    }

    return null;
  }

  // State field(s) for TextFieldEmailRegis widget.
  FocusNode? textFieldEmailRegisFocusNode;
  TextEditingController? textFieldEmailRegisTextController;
  String? Function(BuildContext, String?)?
      textFieldEmailRegisTextControllerValidator;
  String? _textFieldEmailRegisTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Pasien@gmail.com is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for TextFieldWhatsappRegis widget.
  FocusNode? textFieldWhatsappRegisFocusNode;
  TextEditingController? textFieldWhatsappRegisTextController;
  String? Function(BuildContext, String?)?
      textFieldWhatsappRegisTextControllerValidator;
  String? _textFieldWhatsappRegisTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nomor Whatsapp  is required';
    }

    return null;
  }

  // Stores action output result for [Validate Form] action in Button widget.
  bool? validation;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<DokterRow>? result;

  @override
  void initState(BuildContext context) {
    textFieldNamaRegisTextControllerValidator =
        _textFieldNamaRegisTextControllerValidator;
    textFieldEmailRegisTextControllerValidator =
        _textFieldEmailRegisTextControllerValidator;
    textFieldWhatsappRegisTextControllerValidator =
        _textFieldWhatsappRegisTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldNamaRegisFocusNode?.dispose();
    textFieldNamaRegisTextController?.dispose();

    textFieldEmailRegisFocusNode?.dispose();
    textFieldEmailRegisTextController?.dispose();

    textFieldWhatsappRegisFocusNode?.dispose();
    textFieldWhatsappRegisTextController?.dispose();
  }
}
