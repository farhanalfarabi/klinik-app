import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'form_operasional_temp_widget.dart' show FormOperasionalTempWidget;
import 'package:flutter/material.dart';

class FormOperasionalTempModel
    extends FlutterFlowModel<FormOperasionalTempWidget> {
  ///  Local state fields for this page.

  OperasionalDataStruct? formState;
  void updateFormStateStruct(Function(OperasionalDataStruct) updateFn) {
    updateFn(formState ??= OperasionalDataStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDownHariOperasional widget.
  HariOperasional? dropDownHariOperasionalValue;
  FormFieldController<HariOperasional>? dropDownHariOperasionalValueController;
  // State field(s) for DropDownStatusOperasional widget.
  StatusOperasional? dropDownStatusOperasionalValue;
  FormFieldController<StatusOperasional>?
      dropDownStatusOperasionalValueController;
  // State field(s) for DropDownSesiOperasional widget.
  String? dropDownSesiOperasionalValue;
  FormFieldController<String>? dropDownSesiOperasionalValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Kuota Antrian is required';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Default Kuota Antrian is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
