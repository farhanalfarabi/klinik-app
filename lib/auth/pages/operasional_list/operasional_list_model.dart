import '/component/operasional_card/operasional_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'operasional_list_widget.dart' show OperasionalListWidget;
import 'package:flutter/material.dart';

class OperasionalListModel extends FlutterFlowModel<OperasionalListWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for OperasionalCard dynamic component.
  late FlutterFlowDynamicModels<OperasionalCardModel> operasionalCardModels;

  @override
  void initState(BuildContext context) {
    operasionalCardModels =
        FlutterFlowDynamicModels(() => OperasionalCardModel());
  }

  @override
  void dispose() {
    operasionalCardModels.dispose();
  }
}
