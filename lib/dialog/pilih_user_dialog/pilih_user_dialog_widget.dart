import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:text_search/text_search.dart';
import 'pilih_user_dialog_model.dart';
export 'pilih_user_dialog_model.dart';

class PilihUserDialogWidget extends StatefulWidget {
  const PilihUserDialogWidget({
    super.key,
    required this.onClick,
  });

  final Future Function(String userId, DokterSpesialis spesialisDokter)?
      onClick;

  @override
  State<PilihUserDialogWidget> createState() => _PilihUserDialogWidgetState();
}

class _PilihUserDialogWidgetState extends State<PilihUserDialogWidget> {
  late PilihUserDialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PilihUserDialogModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.users = await UserTable().queryRows(
        queryFn: (q) => q,
      );
      _model.allUsers = _model.users!.toList().cast<UserRow>();
      safeSetState(() {});
    });

    _model.textFieldSearchUserNameTextController ??= TextEditingController();
    _model.textFieldSearchUserNameFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  width: 200.0,
                  child: TextFormField(
                    controller: _model.textFieldSearchUserNameTextController,
                    focusNode: _model.textFieldSearchUserNameFocusNode,
                    autofocus: false,
                    obscureText: false,
                    decoration: InputDecoration(
                      isDense: true,
                      labelStyle: FlutterFlowTheme.of(context)
                          .labelMedium
                          .override(
                            fontFamily:
                                FlutterFlowTheme.of(context).labelMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .labelMediumIsCustom,
                          ),
                      hintText: 'Cari Nama User',
                      hintStyle: FlutterFlowTheme.of(context)
                          .labelMedium
                          .override(
                            fontFamily:
                                FlutterFlowTheme.of(context).labelMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .labelMediumIsCustom,
                          ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      filled: true,
                      fillColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).bodyMediumFamily,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).bodyMediumIsCustom,
                        ),
                    cursorColor: FlutterFlowTheme.of(context).primaryText,
                    enableInteractiveSelection: true,
                    validator: _model
                        .textFieldSearchUserNameTextControllerValidator
                        .asValidator(context),
                  ),
                ),
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: FlutterFlowTheme.of(context).primary,
                icon: Icon(
                  Icons.search_sharp,
                  color: FlutterFlowTheme.of(context).info,
                  size: 24.0,
                ),
                onPressed: () async {
                  safeSetState(() {
                    _model.simpleSearchResults = TextSearch((_model.allUsers
                                .map((e) => e.nama)
                                .toList() as List)
                            .cast<String>()
                            .map((str) => TextSearchItem.fromTerms(str, [str]))
                            .toList())
                        .search(
                            _model.textFieldSearchUserNameTextController.text)
                        .map((r) => r.object)
                        .toList();
                    ;
                  });
                  _model.searchedUser = _model.allUsers
                      .where((e) => _model.simpleSearchResults.contains(e.nama))
                      .toList()
                      .cast<UserRow>();
                  safeSetState(() {});
                },
              ),
            ],
          ),
          Builder(
            builder: (context) {
              final usersData = (_model.searchedUser.isNotEmpty
                      ? _model.searchedUser
                      : _model.allUsers)
                  .toList();

              return ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: usersData.length,
                separatorBuilder: (_, __) => SizedBox(height: 10.0),
                itemBuilder: (context, usersDataIndex) {
                  final usersDataItem = usersData[usersDataIndex];
                  return InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onClick?.call(
                        usersDataItem.id,
                        FFAppState().DokterDataState.spesialis!,
                      );
                    },
                    child: Text(
                      usersDataItem.nama,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily:
                                FlutterFlowTheme.of(context).bodyMediumFamily,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .bodyMediumIsCustom,
                          ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
