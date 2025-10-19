import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/component/antrian_card/antrian_card_widget.dart';
import '/component/antrian_card_copy/antrian_card_copy_widget.dart';
import '/component/antrian_stats_comp/antrian_stats_comp_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'homepage_widget.dart' show HomepageWidget;
import 'package:flutter/material.dart';

class HomepageModel extends FlutterFlowModel<HomepageWidget> {
  ///  Local state fields for this page.

  AntrianStatsStruct? antrianStats;
  void updateAntrianStatsStruct(Function(AntrianStatsStruct) updateFn) {
    updateFn(antrianStats ??= AntrianStatsStruct());
  }

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDownStatusDokter widget.
  DokterStatusHarian? dropDownStatusDokterValue;
  FormFieldController<DokterStatusHarian>? dropDownStatusDokterValueController;
  // Stores action output result for [Backend Call - Update Row(s)] action in DropDownStatusDokter widget.
  List<DokterRow>? updateResCopy;
  // Stores action output result for [Backend Call - Update Row(s)] action in DropDownStatusDokter widget.
  List<DokterRow>? updateRes;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  DateTime? datePicked;
  // Stores action output result for [Custom Action - fetchAntrianByTanggaBerobat] action in IconButton widget.
  List<AntrianDataStruct>? antrianByTanggal;
  // Model for AntrianStatsComp component.
  late AntrianStatsCompModel antrianStatsCompModel;
  // Model for AntrianCardCopy component.
  late AntrianCardCopyModel antrianCardCopyModel1;
  // Model for AntrianCardCopy component.
  late AntrianCardCopyModel antrianCardCopyModel2;
  // Model for AntrianCard component.
  late AntrianCardModel antrianCardModel1;
  // Model for AntrianCard component.
  late AntrianCardModel antrianCardModel2;
  // Models for AntrianCard dynamic component.
  late FlutterFlowDynamicModels<AntrianCardModel> antrianCardModels3;

  @override
  void initState(BuildContext context) {
    antrianStatsCompModel = createModel(context, () => AntrianStatsCompModel());
    antrianCardCopyModel1 = createModel(context, () => AntrianCardCopyModel());
    antrianCardCopyModel2 = createModel(context, () => AntrianCardCopyModel());
    antrianCardModel1 = createModel(context, () => AntrianCardModel());
    antrianCardModel2 = createModel(context, () => AntrianCardModel());
    antrianCardModels3 = FlutterFlowDynamicModels(() => AntrianCardModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    antrianStatsCompModel.dispose();
    antrianCardCopyModel1.dispose();
    antrianCardCopyModel2.dispose();
    antrianCardModel1.dispose();
    antrianCardModel2.dispose();
    antrianCardModels3.dispose();
  }
}
