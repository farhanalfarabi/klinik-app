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

Future<List<AntrianDataStruct>?> fetchAntrianByTanggaBerobat(
  BuildContext context,
  DateTime tanggalBerobat,
) async {
  final supabase = Supabase.instance.client;
  List<AntrianDataStruct> finalResult = [];

  try {
    final dokterId = FFAppState().DokterDataState.idDokter;

    final responseAntrian = await supabase
        .from('antrian')
        .select('*, pasien(*)')
        .eq('id_dokter', dokterId)
        .eq('tanggal_berobat', DateFormat('yyyy-MM-dd').format(tanggalBerobat));

    if (responseAntrian.isEmpty) {
      return null;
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

      finalResult.add(AntrianDataStruct.fromMap(antrian));
    }

    return finalResult;
  } catch (e) {
    if (!context.mounted) return null;

    debugPrint("err ${e.toString()}");
    showSnackbar(context, e.toString()); //butuh di test ketik sesi habis
    return null;
  }
}
