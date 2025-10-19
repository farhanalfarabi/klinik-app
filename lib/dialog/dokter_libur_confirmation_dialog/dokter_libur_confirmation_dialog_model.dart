import '/flutter_flow/flutter_flow_util.dart';
import 'dokter_libur_confirmation_dialog_widget.dart'
    show DokterLiburConfirmationDialogWidget;
import 'package:flutter/material.dart';

class DokterLiburConfirmationDialogModel
    extends FlutterFlowModel<DokterLiburConfirmationDialogWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for AlasanKetidakHadiran widget.
  FocusNode? alasanKetidakHadiranFocusNode;
  TextEditingController? alasanKetidakHadiranTextController;
  String? Function(BuildContext, String?)?
      alasanKetidakHadiranTextControllerValidator;
  String? _alasanKetidakHadiranTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field Ini tidak boleh kosong';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    alasanKetidakHadiranTextControllerValidator =
        _alasanKetidakHadiranTextControllerValidator;
  }

  @override
  void dispose() {
    alasanKetidakHadiranFocusNode?.dispose();
    alasanKetidakHadiranTextController?.dispose();
  }
}
