import '/backend/schema/enums/enums.dart';
import '/component/gender_card/gender_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'isi_profile_page_widget.dart' show IsiProfilePageWidget;
import 'package:flutter/material.dart';

class IsiProfilePageModel extends FlutterFlowModel<IsiProfilePageWidget> {
  ///  Local state fields for this page.

  Gender? gender = Gender.Laki_Laki;

  String? kecamatan;

  DateTime? tanggalLahir;

  DokterSpesialis? spesialis = DokterSpesialis.Anak;

  ///  State fields for stateful widgets in this page.

  // Model for GenderCard component.
  late GenderCardModel genderCardModel1;
  // Model for GenderCard component.
  late GenderCardModel genderCardModel2;
  // State field(s) for DropDown widget.
  DokterSpesialis? dropDownValue;
  FormFieldController<DokterSpesialis>? dropDownValueController;
  // State field(s) for DropDownTanggalLahirRegis widget.
  String? dropDownTanggalLahirRegisValue;
  FormFieldController<String>? dropDownTanggalLahirRegisValueController;
  // State field(s) for DropDownBulanLahirRegis widget.
  String? dropDownBulanLahirRegisValue;
  FormFieldController<String>? dropDownBulanLahirRegisValueController;
  // State field(s) for DropDownTahunLahirRegis widget.
  String? dropDownTahunLahirRegisValue;
  FormFieldController<String>? dropDownTahunLahirRegisValueController;
  DateTime? datePicked;
  // State field(s) for DropDownProvinsiRegister widget.
  String? dropDownProvinsiRegisterValue;
  FormFieldController<String>? dropDownProvinsiRegisterValueController;
  // State field(s) for DropDownKabupatenRegister widget.
  String? dropDownKabupatenRegisterValue;
  FormFieldController<String>? dropDownKabupatenRegisterValueController;
  // State field(s) for DropDownKecamatanRegister widget.
  String? dropDownKecamatanRegisterValue;
  FormFieldController<String>? dropDownKecamatanRegisterValueController;

  @override
  void initState(BuildContext context) {
    genderCardModel1 = createModel(context, () => GenderCardModel());
    genderCardModel2 = createModel(context, () => GenderCardModel());
  }

  @override
  void dispose() {
    genderCardModel1.dispose();
    genderCardModel2.dispose();
  }
}
