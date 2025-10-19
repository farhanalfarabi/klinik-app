// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future fetchOperasionalData(BuildContext context) async {
  final supabase = Supabase.instance.client;
  try {
    final idDokter = FFAppState().DokterDataState.idDokter;

    var response = await supabase
        .from('operasional')
        .select('*')
        .eq('id_dokter', idDokter);

    debugPrint("hasil resss ${response.toString()}");

    if (response.isEmpty) {
      FFAppState().DokterDataState.operasional = [];
      return;
    }

    FFAppState().DokterDataState.operasional = _parseOperasionalData(response);
    FFAppState().update(() {});
  } catch (e) {
    if (!context.mounted) return;
    showSnackbar(context, "gagal mengambil data operasional");
    userLogout();
  }
}

List<OperasionalDataStruct> _parseOperasionalData(
    List<Map<String, dynamic>> operasionalData) {
  List<OperasionalDataStruct> ops = [];
  for (var data in operasionalData) {
    data['hari'] =
        HariOperasional.values.firstWhere((g) => g.name == data['hari']);
    data['status'] =
        StatusOperasional.values.firstWhere((g) => g.name == data['status']);
    data['jam_mulai'] = DateFormat.Hms().parse(data['jam_mulai']);
    data['jam_selesai'] = DateFormat.Hms().parse(data['jam_selesai']);
    data['status_kuota'] = StatusKuotaOperasional.values
        .firstWhere((g) => g.name == data['status_kuota']);

    ops.add(OperasionalDataStruct.fromMap(data));
  }

  return ops;
}
