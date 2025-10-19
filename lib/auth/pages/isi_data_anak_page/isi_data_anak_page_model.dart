import '/backend/schema/structs/index.dart';
import '/component/gender_card/gender_card_widget.dart';
import '/component/sesi_dokter_card/sesi_dokter_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'isi_data_anak_page_widget.dart' show IsiDataAnakPageWidget;
import 'package:flutter/material.dart';

class IsiDataAnakPageModel extends FlutterFlowModel<IsiDataAnakPageWidget> {
  ///  Local state fields for this page.

  FormDataAnakStruct? formState;
  void updateFormStateStruct(Function(FormDataAnakStruct) updateFn) {
    updateFn(formState ??= FormDataAnakStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldNamaAnak widget.
  FocusNode? textFieldNamaAnakFocusNode;
  TextEditingController? textFieldNamaAnakTextController;
  String? Function(BuildContext, String?)?
      textFieldNamaAnakTextControllerValidator;
  String? _textFieldNamaAnakTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Harap Isi Nama Anak Anda';
    }

    return null;
  }

  // Model for GenderCard component.
  late GenderCardModel genderCardModel1;
  // Model for GenderCard component.
  late GenderCardModel genderCardModel2;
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
      return 'Harap isi keluhan';
    }

    return null;
  }

  // Models for SesiDokterCard dynamic component.
  late FlutterFlowDynamicModels<SesiDokterCardModel> sesiDokterCardModels;
  // Stores action output result for [Validate Form] action in Button widget.
  bool? formValidation;

  @override
  void initState(BuildContext context) {
    textFieldNamaAnakTextControllerValidator =
        _textFieldNamaAnakTextControllerValidator;
    genderCardModel1 = createModel(context, () => GenderCardModel());
    genderCardModel2 = createModel(context, () => GenderCardModel());
    textFieldKeluhanTextControllerValidator =
        _textFieldKeluhanTextControllerValidator;
    sesiDokterCardModels =
        FlutterFlowDynamicModels(() => SesiDokterCardModel());
  }

  @override
  void dispose() {
    textFieldNamaAnakFocusNode?.dispose();
    textFieldNamaAnakTextController?.dispose();

    genderCardModel1.dispose();
    genderCardModel2.dispose();
    textFieldKeluhanFocusNode?.dispose();
    textFieldKeluhanTextController?.dispose();

    sesiDokterCardModels.dispose();
  }
}
