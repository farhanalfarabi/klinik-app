import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'detail_pasien_widget.dart' show DetailPasienWidget;
import 'package:flutter/material.dart';

class DetailPasienModel extends FlutterFlowModel<DetailPasienWidget> {
  ///  Local state fields for this page.

  AntrianDataStruct? antrianData;
  void updateAntrianDataStruct(Function(AntrianDataStruct) updateFn) {
    updateFn(antrianData ??= AntrianDataStruct());
  }

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  MetodeBayar? dropDownValue;
  FormFieldController<MetodeBayar>? dropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
