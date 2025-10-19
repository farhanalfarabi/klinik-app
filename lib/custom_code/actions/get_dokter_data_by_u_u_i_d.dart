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

Future getDokterDataByUUID(BuildContext context, String uuid) async {
  try {
    final supabase = Supabase.instance.client;
    final response = await supabase
        .from('dokter')
        .select('*')
        .eq('uuid', uuid)
        .maybeSingle();

    if (response == null) {
      if (!context.mounted) return null;
      showSnackbar(context, "Gagal mendapatkan data dokter");
      userLogout();
      return;
    }

    FFAppState().DokterDataState.idDokter = response['id_dokter'];
    FFAppState().DokterDataState.nama = response['nama'];
    FFAppState().DokterDataState.hp = response['hp'];
    FFAppState().DokterDataState.email = response['email'];
    FFAppState().DokterDataState.gender =
        Gender.values.firstWhere((g) => g.name == response['gender']);
    FFAppState().DokterDataState.statusHarian = DokterStatusHarian.values
        .firstWhere((g) => g.name == response['status_harian']);
    FFAppState().DokterDataState.spesialis = DokterSpesialis.values
        .firstWhere((g) => g.name == response['spesialis']);
    FFAppState().DokterDataState.kota = response['kota'];
    FFAppState().DokterDataState.alamat = response['alamat'];
    FFAppState().DokterDataState.kodeDokter = response['kode_dokter'];
    FFAppState().DokterDataState.uuid = response['uuid'];
    FFAppState().DokterDataState.alasanKetidakhadiran =
        response['alasan_ketidakhadiran'];

    FFAppState().update(() {});
  } catch (e, trace) {
    debugPrint(trace.toString());
    if (!context.mounted) return;
    showSnackbar(context, "Terjadi Kesalahan: $e");
    userLogout();
  }
}
