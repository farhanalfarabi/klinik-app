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

Future fetchAntrianData(BuildContext context) async {
  final supabase = Supabase.instance.client;
  List<AntrianDataStruct> finalData = [];

  try {
    final dokterId = FFAppState().DokterDataState.idDokter;

    final now = DateTime.now();

    final responseAntrian = await supabase
        .from('antrian')
        .select('*, pasien(*)')
        .eq('id_dokter', dokterId)
        .eq('tanggal_berobat', DateFormat('yyyy-MM-dd').format(now));

    if (responseAntrian.isEmpty) {
      return;
    }

    for (final antrian in responseAntrian) {
      antrian["tanggal_daftar"] = DateTime.parse(antrian["tanggal_daftar"]);
      antrian["tanggal_berobat"] = DateTime.parse(antrian["tanggal_berobat"]);
      antrian['metode_bayar'] = MetodeBayar.values
          .firstWhere((e) => e.name == antrian['metode_bayar']);
      antrian['status_antrian'] = StatusAntrian.values
          .firstWhere((e) => e.name == antrian['status_antrian']);

      antrian["waktu_tiba"] = antrian["waktu_tiba"] != null
          ? DateFormat.Hms().parse(antrian["waktu_tiba"])
          : null;
      antrian["waktu_masuk"] = antrian["waktu_masuk"] != null
          ? DateFormat.Hms().parse(antrian["waktu_masuk"])
          : null;
      antrian["waktu_keluar"] = antrian["waktu_keluar"] != null
          ? DateFormat.Hms().parse(antrian["waktu_keluar"])
          : null;

      if (antrian['pasien'].isNotEmpty) {
        antrian['pasien']['tanggal_lahir'] =
            DateTime.parse(antrian['pasien']['tanggal_lahir']);
        antrian['pasien']['jenis_pasien'] = DokterSpesialis.values
            .firstWhere((e) => e.name == antrian['pasien']['jenis_pasien']);
      }

      finalData.add(AntrianDataStruct.fromMap(antrian));
    }

    FFAppState().AntrianDataState = finalData;
    FFAppState().update(() {});
  } catch (e) {
    if (!context.mounted) return;

    showSnackbar(context, "gagal mengambil data antrian: ${e.toString()}");
    userLogout();
    context.goNamed('LoginPage');
  }
}
