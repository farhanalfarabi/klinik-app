import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/component/antrian_card/antrian_card_widget.dart';
import '/component/antrian_card_copy/antrian_card_copy_widget.dart';
import '/component/antrian_stats_comp/antrian_stats_comp_widget.dart';
import '/dialog/dokter_libur_confirmation_dialog/dokter_libur_confirmation_dialog_widget.dart';
import '/dialog/filter_antrian_dialog/filter_antrian_dialog_widget.dart';
import '/flutter_flow/flutter_flow_button_tabbar.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'homepage_model.dart';
export 'homepage_model.dart';

class HomepageWidget extends StatefulWidget {
  const HomepageWidget({super.key});

  static String routeName = 'Homepage';
  static String routePath = '/homepage';

  @override
  State<HomepageWidget> createState() => _HomepageWidgetState();
}

class _HomepageWidgetState extends State<HomepageWidget>
    with TickerProviderStateMixin {
  late HomepageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomepageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.updateAntrianStatsStruct(
        (e) => e..date = getCurrentTimestamp,
      );
      safeSetState(() {});
      if (FFAppState().DokterDataState.idDokter == 0) {
        await actions.getDokterDataByUUID(
          context,
          currentUserUid,
        );
        await actions.fetchAntrianData(
          context,
        );
        await actions.fetchOperasionalData(
          context,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'woooo',
              style: TextStyle(
                color: FlutterFlowTheme.of(context).primaryText,
              ),
            ),
            duration: Duration(milliseconds: 4000),
            backgroundColor: FlutterFlowTheme.of(context).secondary,
          ),
        );
      }

      // Observe Antrian
      await actions.observeDatabaseTable(
        'antrian',
        () async {
          await actions.fetchAntrianData(
            context,
          );
        },
      );
      // Observe Operasional
      await actions.observeDatabaseTable(
        'operasional',
        () async {
          await actions.fetchOperasionalData(
            context,
          );
        },
      );
      // Observe DokterData
      await actions.observeDatabaseTable(
        'dokter',
        () async {
          await actions.getDokterDataByUUID(
            context,
            currentUserUid,
          );
        },
      );
    });

    _model.tabBarController = TabController(
      vsync: this,
      length: 2,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFFCFCFC),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              () {
                if (MediaQuery.sizeOf(context).width < kBreakpointSmall) {
                  return 16.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointMedium) {
                  return 30.0;
                } else if (MediaQuery.sizeOf(context).width <
                    kBreakpointLarge) {
                  return 30.0;
                } else {
                  return 40.0;
                }
              }(),
              0.0,
            )),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Selamat Datang, ${FFAppState().DokterDataState.nama}',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .titleLargeFamily,
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .titleLargeIsCustom,
                                ),
                          ),
                          Text(
                            dateTimeFormat(
                                "EEEE, d MMMM y", getCurrentTimestamp),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodyMediumFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodyMediumIsCustom,
                                ),
                          ),
                          Text(
                            'Status Dokter ${FFAppState().DokterDataState.statusHarian?.name}',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: FlutterFlowTheme.of(context)
                                      .bodyMediumFamily,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  useGoogleFonts: !FlutterFlowTheme.of(context)
                                      .bodyMediumIsCustom,
                                ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFF00B4D8),
                          borderRadius: BorderRadius.circular(24.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(2.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              context.pushNamed(ProfilePageWidget.routeName);
                            },
                            child: Container(
                              width: 50.0,
                              height: 50.0,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              child: Image.asset(
                                'assets/images/sergio-de-paula-c_GmwfHBDzk-unsplash.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 25.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 6.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Builder(
                                builder: (context) =>
                                    FlutterFlowDropDown<DokterStatusHarian>(
                                  controller: _model
                                          .dropDownStatusDokterValueController ??=
                                      FormFieldController<DokterStatusHarian>(
                                          null),
                                  options: List<DokterStatusHarian>.from(
                                      DokterStatusHarian.values),
                                  optionLabels: DokterStatusHarian.values
                                      .map((e) => e.name)
                                      .toList(),
                                  onChanged: (val) async {
                                    safeSetState(() =>
                                        _model.dropDownStatusDokterValue = val);
                                    if ((_model.dropDownStatusDokterValue ==
                                            DokterStatusHarian.Libur) ||
                                        (_model.dropDownStatusDokterValue ==
                                            DokterStatusHarian.Libur)) {
                                      await showDialog(
                                        context: context,
                                        builder: (dialogContext) {
                                          return Dialog(
                                            elevation: 0,
                                            insetPadding: EdgeInsets.zero,
                                            backgroundColor: Colors.transparent,
                                            alignment: AlignmentDirectional(
                                                    0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                            child: GestureDetector(
                                              onTap: () {
                                                FocusScope.of(dialogContext)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: Container(
                                                height:
                                                    MediaQuery.sizeOf(context)
                                                            .height *
                                                        0.3,
                                                width:
                                                    MediaQuery.sizeOf(context)
                                                            .width *
                                                        0.9,
                                                child:
                                                    DokterLiburConfirmationDialogWidget(
                                                  statusDokter: _model
                                                      .dropDownStatusDokterValue!,
                                                  onConfirmClick:
                                                      (alasan) async {
                                                    await SupabaseEdgeFunctionGroup
                                                        .notifyStatusDokterCall
                                                        .call(
                                                      dokterId: FFAppState()
                                                          .DokterDataState
                                                          .idDokter,
                                                      statusLama: FFAppState()
                                                          .DokterDataState
                                                          .statusHarian
                                                          ?.name,
                                                      statusBaru: _model
                                                          .dropDownStatusDokterValue
                                                          ?.name,
                                                    );

                                                    await DokterTable().update(
                                                      data: {
                                                        'status_harian': _model
                                                            .dropDownStatusDokterValue
                                                            ?.name,
                                                        'alasan_ketidakhadiran':
                                                            alasan,
                                                      },
                                                      matchingRows: (rows) =>
                                                          rows.eqOrNull(
                                                        'uuid',
                                                        currentUserUid,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      var confirmDialogResponse =
                                          await showDialog<bool>(
                                                context: context,
                                                builder: (alertDialogContext) {
                                                  return AlertDialog(
                                                    title: Text('Konfirmasi'),
                                                    content: Text(
                                                        'Anda yakin ingin mengubah status dokter menjadi ${_model.dropDownStatusDokterValue?.name}'),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                alertDialogContext,
                                                                false),
                                                        child: Text('Cancel'),
                                                      ),
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                alertDialogContext,
                                                                true),
                                                        child: Text('Confirm'),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ) ??
                                              false;
                                      if (confirmDialogResponse) {
                                        await SupabaseEdgeFunctionGroup
                                            .notifyStatusDokterCall
                                            .call(
                                          dokterId: FFAppState()
                                              .DokterDataState
                                              .idDokter,
                                          statusLama: FFAppState()
                                              .DokterDataState
                                              .statusHarian
                                              ?.name,
                                          statusBaru: _model
                                              .dropDownStatusDokterValue?.name,
                                        );

                                        await DokterTable().update(
                                          data: {
                                            'status_harian': _model
                                                .dropDownStatusDokterValue
                                                ?.name,
                                          },
                                          matchingRows: (rows) => rows.eqOrNull(
                                            'uuid',
                                            currentUserUid,
                                          ),
                                        );
                                      }
                                    }

                                    safeSetState(() {});
                                  },
                                  width: 200.0,
                                  height: 40.0,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .bodyMediumFamily,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .bodyMediumIsCustom,
                                      ),
                                  hintText: 'Status Dokter',
                                  icon: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  elevation: 2.0,
                                  borderColor: Colors.transparent,
                                  borderWidth: 0.0,
                                  borderRadius: 8.0,
                                  margin: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  hidesUnderline: true,
                                  isOverButton: false,
                                  isSearchable: false,
                                  isMultiSelect: false,
                                ),
                              ),
                            ),
                            if (FFAppState().DokterDataState.statusHarian ==
                                DokterStatusHarian.Ada)
                              Expanded(
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    context
                                        .pushNamed(PilihUserWidget.routeName);
                                  },
                                  text: 'Daftar Langsung',
                                  options: FFButtonOptions(
                                    height: 40.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmallFamily,
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .titleSmallIsCustom,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(width: 24.0)),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Builder(
                          builder: (context) {
                            if (FFAppState().DokterDataState.statusHarian ==
                                DokterStatusHarian.Ada) {
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: Border.all(
                                    width: 1.0,
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 10.0, 0.0, 10.0),
                                      child: Text(
                                        'Saat Ini Sedang Pemeriksaan',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMediumFamily,
                                              fontSize: 18.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .titleMediumIsCustom,
                                            ),
                                      ),
                                    ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        'No Antrian ',
                                        style: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLargeFamily,
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .labelLargeIsCustom,
                                            ),
                                      ),
                                    ),
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          FFAppState()
                                                  .AntrianDataState
                                                  .isNotEmpty
                                              ? FFAppState()
                                                  .AntrianDataState
                                                  .where((e) =>
                                                      e.statusAntrian ==
                                                      StatusAntrian.Masuk)
                                                  .toList()
                                                  .sortedList(
                                                      keyOf: (e) => e.noAntrian,
                                                      desc: false)
                                                  .lastOrNull
                                                  ?.noAntrian
                                                  .toString()
                                              : '0',
                                          '0',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .displayLarge
                                            .override(
                                              fontFamily:
                                                  FlutterFlowTheme.of(context)
                                                      .displayLargeFamily,
                                              letterSpacing: 0.0,
                                              useGoogleFonts:
                                                  !FlutterFlowTheme.of(context)
                                                      .displayLargeIsCustom,
                                            ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 6.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              FFAppState()
                                                      .AntrianDataState
                                                      .isNotEmpty
                                                  ? FFAppState()
                                                      .AntrianDataState
                                                      .where((e) =>
                                                          e.statusAntrian ==
                                                          StatusAntrian.Masuk)
                                                      .toList()
                                                      .sortedList(
                                                          keyOf: (e) =>
                                                              e.noAntrian,
                                                          desc: false)
                                                      .lastOrNull
                                                      ?.pasien
                                                      .namaPasien
                                                  : 'Tidak ada antrian',
                                              'Nyonya Menir',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeFamily,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeIsCustom,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                    Text(
                                      functions.cekSesiSekarang(
                                          FFAppState().DokterDataState),
                                      style: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .labelLargeFamily,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .labelLargeIsCustom,
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 6.0, 0.0, 10.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Waktu Masuk:',
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeFamily,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeIsCustom,
                                                ),
                                          ),
                                          Text(
                                            valueOrDefault<String>(
                                              FFAppState()
                                                      .AntrianDataState
                                                      .isNotEmpty
                                                  ? dateTimeFormat(
                                                      "Hm",
                                                      FFAppState()
                                                          .AntrianDataState
                                                          .where((e) =>
                                                              e.statusAntrian ==
                                                              StatusAntrian
                                                                  .Masuk)
                                                          .toList()
                                                          .sortedList(
                                                              keyOf: (e) =>
                                                                  e.noAntrian,
                                                              desc: false)
                                                          .lastOrNull
                                                          ?.waktuMasuk)
                                                  : '--:--',
                                              '--:--',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeFamily,
                                                  letterSpacing: 0.0,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .labelLargeIsCustom,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            } else if ((FFAppState()
                                        .DokterDataState
                                        .statusHarian ==
                                    DokterStatusHarian.Libur) ||
                                (FFAppState().DokterDataState.statusHarian ==
                                    DokterStatusHarian.Cuti)) {
                              return Text(
                                'Hari ini dokter${FFAppState().DokterDataState.nama}${FFAppState().DokterDataState.statusHarian?.name} dengan alasan ${FFAppState().DokterDataState.alasanKetidakhadiran}',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleLargeFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleLargeIsCustom,
                                    ),
                              );
                            } else {
                              return Text(
                                'Halo Admin, hari ini sudah ada ${FFAppState().AntrianDataState.length.toString()} Pasien yang akan berobat, apakah dokter hadir ? (Pilih status dokter di atas)',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleLargeFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleLargeIsCustom,
                                    ),
                              );
                            }
                          },
                        ),
                      ),
                    ].divide(SizedBox(height: 5.0)),
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment(0.0, 0),
                        child: FlutterFlowButtonTabBar(
                          useToggleButtonStyle: true,
                          labelStyle: FlutterFlowTheme.of(context)
                              .titleSmall
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleSmallFamily,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .titleSmallIsCustom,
                              ),
                          unselectedLabelStyle: FlutterFlowTheme.of(context)
                              .titleSmall
                              .override(
                                fontFamily: FlutterFlowTheme.of(context)
                                    .titleSmallFamily,
                                letterSpacing: 0.0,
                                useGoogleFonts: !FlutterFlowTheme.of(context)
                                    .titleSmallIsCustom,
                              ),
                          labelColor: FlutterFlowTheme.of(context).primaryText,
                          unselectedLabelColor:
                              FlutterFlowTheme.of(context).secondaryText,
                          backgroundColor: FlutterFlowTheme.of(context).accent1,
                          unselectedBackgroundColor:
                              FlutterFlowTheme.of(context).alternate,
                          borderColor: FlutterFlowTheme.of(context).primary,
                          unselectedBorderColor:
                              FlutterFlowTheme.of(context).alternate,
                          borderWidth: 2.0,
                          borderRadius: 8.0,
                          elevation: 0.0,
                          buttonMargin: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 8.0, 0.0),
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 16.0),
                          tabs: [
                            Tab(
                              text: 'Rekapan',
                            ),
                            Tab(
                              text: 'Antrian',
                            ),
                          ],
                          controller: _model.tabBarController,
                          onTap: (i) async {
                            [() async {}, () async {}][i]();
                          },
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          controller: _model.tabBarController,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 12.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          valueOrDefault<String>(
                                            _model.antrianStats!.antrianData
                                                    .isNotEmpty
                                                ? dateTimeFormat("yMd",
                                                    _model.antrianStats?.date)
                                                : 'Hari Ini ',
                                            'Hari Ini',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLargeFamily,
                                                letterSpacing: 0.0,
                                                useGoogleFonts:
                                                    !FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLargeIsCustom,
                                              ),
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          if (_model.antrianStats
                                                      ?.antrianData !=
                                                  null &&
                                              (_model.antrianStats
                                                      ?.antrianData)!
                                                  .isNotEmpty)
                                            FFButtonWidget(
                                              onPressed: () async {
                                                _model.updateAntrianStatsStruct(
                                                  (e) => e
                                                    ..date = getCurrentTimestamp
                                                    ..antrianData = [],
                                                );
                                                safeSetState(() {});
                                              },
                                              text: 'Reset',
                                              options: FFButtonOptions(
                                                height: 35.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        16.0, 0.0, 16.0, 0.0),
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmallFamily,
                                                          color: Colors.white,
                                                          letterSpacing: 0.0,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleSmallIsCustom,
                                                        ),
                                                elevation: 0.0,
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                              ),
                                            ),
                                          FlutterFlowIconButton(
                                            borderRadius: 8.0,
                                            buttonSize: 35.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                            icon: Icon(
                                              Icons.date_range_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              size: 20.0,
                                            ),
                                            onPressed: () async {
                                              final _datePickedDate =
                                                  await showDatePicker(
                                                context: context,
                                                barrierDismissible: false,
                                                initialDate: (_model
                                                        .antrianStats?.date ??
                                                    DateTime.now()),
                                                firstDate: DateTime(1900),
                                                lastDate: (_model
                                                        .antrianStats?.date ??
                                                    DateTime.now()),
                                                builder: (context, child) {
                                                  return wrapInMaterialDatePickerTheme(
                                                    context,
                                                    child!,
                                                    headerBackgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    headerForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    headerTextStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .headlineLarge
                                                            .override(
                                                              fontFamily:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineLargeFamily,
                                                              fontSize: 32.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              useGoogleFonts:
                                                                  !FlutterFlowTheme.of(
                                                                          context)
                                                                      .headlineLargeIsCustom,
                                                            ),
                                                    pickerBackgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryBackground,
                                                    pickerForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    selectedDateTimeBackgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    selectedDateTimeForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    actionButtonForegroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    iconSize: 24.0,
                                                  );
                                                },
                                              );

                                              if (_datePickedDate != null) {
                                                safeSetState(() {
                                                  _model.datePicked = DateTime(
                                                    _datePickedDate.year,
                                                    _datePickedDate.month,
                                                    _datePickedDate.day,
                                                  );
                                                });
                                              } else if (_model.datePicked !=
                                                  null) {
                                                safeSetState(() {
                                                  _model.datePicked =
                                                      _model.antrianStats?.date;
                                                });
                                              }
                                              if (_model.datePicked != null) {
                                                _model.antrianByTanggal =
                                                    await actions
                                                        .fetchAntrianByTanggaBerobat(
                                                  context,
                                                  _model.datePicked!,
                                                );
                                                if (_model.antrianByTanggal !=
                                                        null &&
                                                    (_model.antrianByTanggal)!
                                                        .isNotEmpty) {
                                                  _model.antrianStats =
                                                      AntrianStatsStruct(
                                                    date: _model.datePicked,
                                                    antrianData:
                                                        _model.antrianByTanggal,
                                                  );
                                                  safeSetState(() {});
                                                } else {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'Data Pada Tanggal Tersebut Tidak Ada',
                                                        style: TextStyle(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                        ),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                      backgroundColor:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                    ),
                                                  );
                                                  _model
                                                      .updateAntrianStatsStruct(
                                                    (e) => e
                                                      ..date =
                                                          getCurrentTimestamp
                                                      ..antrianData = [],
                                                  );
                                                  safeSetState(() {});
                                                }
                                              }

                                              safeSetState(() {});
                                            },
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    ],
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.antrianStatsCompModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: AntrianStatsCompWidget(
                                    antrianData: _model.antrianStats!
                                            .antrianData.isNotEmpty
                                        ? _model.antrianStats!.antrianData
                                        : FFAppState().AntrianDataState,
                                  ),
                                ),
                              ],
                            ),
                            Stack(
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Builder(
                                      builder: (context) {
                                        if (FFAppState()
                                                .AntrianDataState
                                                .where((e) =>
                                                    (e.statusAntrian ==
                                                        StatusAntrian.Masuk) ||
                                                    (e.statusAntrian ==
                                                        StatusAntrian
                                                            .Di_Tempat))
                                                .toList()
                                                .length >=
                                            2) {
                                          return Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 16.0),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  6.0),
                                                      child: Text(
                                                        'Antrian Saat Ini',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                    wrapWithModel(
                                                      model: _model
                                                          .antrianCardCopyModel1,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          AntrianCardCopyWidget(
                                                        dataAntrian: FFAppState()
                                                            .AntrianDataState
                                                            .where((e) =>
                                                                e.statusAntrian ==
                                                                StatusAntrian
                                                                    .Masuk)
                                                            .toList()
                                                            .sortedList(
                                                                keyOf: (e) =>
                                                                    e.noAntrian,
                                                                desc: false)
                                                            .lastOrNull!,
                                                        arrowRightOnClick:
                                                            () async {
                                                          context.pushNamed(
                                                            DetailPasienWidget
                                                                .routeName,
                                                            queryParameters: {
                                                              'antrianData':
                                                                  serializeParam(
                                                                FFAppState()
                                                                    .AntrianDataState
                                                                    .where((e) =>
                                                                        e.statusAntrian ==
                                                                        StatusAntrian
                                                                            .Masuk)
                                                                    .toList()
                                                                    .sortedList(
                                                                        keyOf: (e) => e
                                                                            .noAntrian,
                                                                        desc:
                                                                            false)
                                                                    .lastOrNull,
                                                                ParamType
                                                                    .DataStruct,
                                                              ),
                                                            }.withoutNulls,
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  0.0,
                                                                  6.0),
                                                      child: Text(
                                                        'Antrian Selanjutnya',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMediumFamily,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  useGoogleFonts:
                                                                      !FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelMediumIsCustom,
                                                                ),
                                                      ),
                                                    ),
                                                    wrapWithModel(
                                                      model: _model
                                                          .antrianCardCopyModel2,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          AntrianCardCopyWidget(
                                                        dataAntrian: FFAppState()
                                                            .AntrianDataState
                                                            .where((e) =>
                                                                e.statusAntrian ==
                                                                StatusAntrian
                                                                    .Di_Tempat)
                                                            .toList()
                                                            .sortedList(
                                                                keyOf: (e) =>
                                                                    e.noAntrian,
                                                                desc: false)
                                                            .firstOrNull!,
                                                        arrowRightOnClick:
                                                            () async {
                                                          context.pushNamed(
                                                            DetailPasienWidget
                                                                .routeName,
                                                            queryParameters: {
                                                              'antrianData':
                                                                  serializeParam(
                                                                FFAppState()
                                                                    .AntrianDataState
                                                                    .where((e) =>
                                                                        e.statusAntrian ==
                                                                        StatusAntrian
                                                                            .Di_Tempat)
                                                                    .toList()
                                                                    .sortedList(
                                                                        keyOf: (e) => e
                                                                            .noAntrian,
                                                                        desc:
                                                                            false)
                                                                    .firstOrNull,
                                                                ParamType
                                                                    .DataStruct,
                                                              ),
                                                            }.withoutNulls,
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        } else if (FFAppState()
                                                .AntrianDataState
                                                .where((e) =>
                                                    e.statusAntrian ==
                                                    StatusAntrian.Masuk)
                                                .toList()
                                                .length >=
                                            1) {
                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'Antrian Saat Ini',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMediumFamily,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelMediumIsCustom,
                                                        ),
                                              ),
                                              wrapWithModel(
                                                model: _model.antrianCardModel1,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: AntrianCardWidget(
                                                  dataAntrian: FFAppState()
                                                      .AntrianDataState
                                                      .where((e) =>
                                                          e.statusAntrian ==
                                                          StatusAntrian.Masuk)
                                                      .toList()
                                                      .sortedList(
                                                          keyOf: (e) =>
                                                              e.noAntrian,
                                                          desc: false)
                                                      .lastOrNull!,
                                                  arrowRightOnClick: () async {
                                                    context.pushNamed(
                                                      DetailPasienWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'antrianData':
                                                            serializeParam(
                                                          FFAppState()
                                                              .AntrianDataState
                                                              .where((e) =>
                                                                  e.statusAntrian ==
                                                                  StatusAntrian
                                                                      .Masuk)
                                                              .toList()
                                                              .sortedList(
                                                                  keyOf: (e) =>
                                                                      e.noAntrian,
                                                                  desc: false)
                                                              .lastOrNull,
                                                          ParamType.DataStruct,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          );
                                        } else if (FFAppState()
                                                .AntrianDataState
                                                .where((e) =>
                                                    e.statusAntrian ==
                                                    StatusAntrian.Di_Tempat)
                                                .toList()
                                                .length >=
                                            1) {
                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                'Antrian Selanjutnya',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          fontFamily:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMediumFamily,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          useGoogleFonts:
                                                              !FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelMediumIsCustom,
                                                        ),
                                              ),
                                              wrapWithModel(
                                                model: _model.antrianCardModel2,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: AntrianCardWidget(
                                                  dataAntrian: FFAppState()
                                                      .AntrianDataState
                                                      .where((e) =>
                                                          e.statusAntrian ==
                                                          StatusAntrian
                                                              .Di_Tempat)
                                                      .toList()
                                                      .sortedList(
                                                          keyOf: (e) =>
                                                              e.noAntrian,
                                                          desc: false)
                                                      .firstOrNull!,
                                                  arrowRightOnClick: () async {
                                                    context.pushNamed(
                                                      DetailPasienWidget
                                                          .routeName,
                                                      queryParameters: {
                                                        'antrianData':
                                                            serializeParam(
                                                          FFAppState()
                                                              .AntrianDataState
                                                              .where((e) =>
                                                                  e.statusAntrian ==
                                                                  StatusAntrian
                                                                      .Di_Tempat)
                                                              .toList()
                                                              .sortedList(
                                                                  keyOf: (e) =>
                                                                      e.noAntrian,
                                                                  desc: false)
                                                              .firstOrNull,
                                                          ParamType.DataStruct,
                                                        ),
                                                      }.withoutNulls,
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          );
                                        } else {
                                          return Stack(
                                            children: [],
                                          );
                                        }
                                      },
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 8.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Semua Antrian',
                                            style: FlutterFlowTheme.of(context)
                                                .labelMedium
                                                .override(
                                                  fontFamily:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelMediumFamily,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  useGoogleFonts:
                                                      !FlutterFlowTheme.of(
                                                              context)
                                                          .labelMediumIsCustom,
                                                ),
                                          ),
                                          Builder(
                                            builder: (context) => InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                await showDialog(
                                                  context: context,
                                                  builder: (dialogContext) {
                                                    return Dialog(
                                                      elevation: 0,
                                                      insetPadding:
                                                          EdgeInsets.zero,
                                                      backgroundColor:
                                                          Colors.transparent,
                                                      alignment:
                                                          AlignmentDirectional(
                                                                  0.0, 0.0)
                                                              .resolve(
                                                                  Directionality.of(
                                                                      context)),
                                                      child: GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(
                                                                  dialogContext)
                                                              .unfocus();
                                                          FocusManager.instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child: Container(
                                                          height:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .height *
                                                                  0.8,
                                                          child:
                                                              FilterAntrianDialogWidget(),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                              child: Icon(
                                                Icons.filter_alt,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                size: 24.0,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Builder(
                                      builder: (context) {
                                        final antrianItem = ((FFAppState()
                                                        .FilterAntrianState
                                                        .statusAntrian
                                                        .isNotEmpty) ||
                                                    (FFAppState()
                                                        .FilterAntrianState
                                                        .metodePembayaran
                                                        .isNotEmpty)
                                                ? functions.filterAntrian(
                                                    FFAppState()
                                                        .AntrianDataState
                                                        .toList(),
                                                    FFAppState()
                                                        .FilterAntrianState)
                                                : FFAppState().AntrianDataState)
                                            .toList();

                                        return ListView.separated(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          scrollDirection: Axis.vertical,
                                          itemCount: antrianItem.length,
                                          separatorBuilder: (_, __) =>
                                              SizedBox(height: 8.0),
                                          itemBuilder:
                                              (context, antrianItemIndex) {
                                            final antrianItemItem =
                                                antrianItem[antrianItemIndex];
                                            return wrapWithModel(
                                              model: _model.antrianCardModels3
                                                  .getModel(
                                                antrianItemIndex.toString(),
                                                antrianItemIndex,
                                              ),
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: AntrianCardWidget(
                                                key: Key(
                                                  'Key02n_${antrianItemIndex.toString()}',
                                                ),
                                                dataAntrian: antrianItemItem,
                                                arrowRightOnClick: () async {
                                                  context.pushNamed(
                                                    DetailPasienWidget
                                                        .routeName,
                                                    queryParameters: {
                                                      'antrianData':
                                                          serializeParam(
                                                        antrianItemItem,
                                                        ParamType.DataStruct,
                                                      ),
                                                    }.withoutNulls,
                                                  );
                                                },
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
