import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'filter_antrian_dialog_widget.dart' show FilterAntrianDialogWidget;
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class FilterAntrianDialogModel
    extends FlutterFlowModel<FilterAntrianDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController1;

  // State field(s) for Checkbox widget.
  Map<StatusAntrian, bool> checkboxValueMap1 = {};
  List<StatusAntrian> get checkboxCheckedItems1 => checkboxValueMap1.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  // State field(s) for Expandable widget.
  late ExpandableController expandableExpandableController2;

  // State field(s) for Checkbox widget.
  Map<MetodeBayar, bool> checkboxValueMap2 = {};
  List<MetodeBayar> get checkboxCheckedItems2 => checkboxValueMap2.entries
      .where((e) => e.value)
      .map((e) => e.key)
      .toList();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    expandableExpandableController1.dispose();
    expandableExpandableController2.dispose();
  }
}
