import '/backend/schema/structs/index.dart';
import '/component/sesi_dokter_card/sesi_dokter_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'isi_data_kandungan_page_widget.dart' show IsiDataKandunganPageWidget;
import 'package:flutter/material.dart';

class IsiDataKandunganPageModel
    extends FlutterFlowModel<IsiDataKandunganPageWidget> {
  ///  Local state fields for this page.

  FormDataKandunganStruct? formState;
  void updateFormStateStruct(Function(FormDataKandunganStruct) updateFn) {
    updateFn(formState ??= FormDataKandunganStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldNamaPasien widget.
  FocusNode? textFieldNamaPasienFocusNode;
  TextEditingController? textFieldNamaPasienTextController;
  String? Function(BuildContext, String?)?
      textFieldNamaPasienTextControllerValidator;
  String? _textFieldNamaPasienTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nama Pasien is required';
    }

    return null;
  }

  // State field(s) for DropDownUmurKandungan widget.
  int? dropDownUmurKandunganValue;
  FormFieldController<int>? dropDownUmurKandunganValueController;
  // State field(s) for DropDownAnakKe widget.
  int? dropDownAnakKeValue;
  FormFieldController<int>? dropDownAnakKeValueController;
  // State field(s) for DropDownTanggalRegisterDataAnak widget.
  String? dropDownTanggalRegisterDataAnakValue;
  FormFieldController<String>? dropDownTanggalRegisterDataAnakValueController;
  // State field(s) for DropDownBulanRegisterDataAnak widget.
  String? dropDownBulanRegisterDataAnakValue;
  FormFieldController<String>? dropDownBulanRegisterDataAnakValueController;
  // State field(s) for DropDownTahunRegisterDataAnak widget.
  String? dropDownTahunRegisterDataAnakValue;
  FormFieldController<String>? dropDownTahunRegisterDataAnakValueController;
  DateTime? datePicked;
  // State field(s) for TextFieldKeluhan widget.
  FocusNode? textFieldKeluhanFocusNode;
  TextEditingController? textFieldKeluhanTextController;
  String? Function(BuildContext, String?)?
      textFieldKeluhanTextControllerValidator;
  String? _textFieldKeluhanTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Isi keluhan anda... is required';
    }

    return null;
  }

  // Models for SesiDokterCard dynamic component.
  late FlutterFlowDynamicModels<SesiDokterCardModel> sesiDokterCardModels;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? formValidation;

  @override
  void initState(BuildContext context) {
    textFieldNamaPasienTextControllerValidator =
        _textFieldNamaPasienTextControllerValidator;
    textFieldKeluhanTextControllerValidator =
        _textFieldKeluhanTextControllerValidator;
    sesiDokterCardModels =
        FlutterFlowDynamicModels(() => SesiDokterCardModel());
  }

  @override
  void dispose() {
    textFieldNamaPasienFocusNode?.dispose();
    textFieldNamaPasienTextController?.dispose();

    textFieldKeluhanFocusNode?.dispose();
    textFieldKeluhanTextController?.dispose();

    sesiDokterCardModels.dispose();
  }
}
