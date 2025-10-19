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

Future batalAntrianAction(
  BuildContext context,
  int antrianId,
) async {
  final supabase = Supabase.instance.client;

  try {
    await supabase
        .from('antrian')
        .update(
            {'status_antrian': StatusAntrian.Batal.name, 'no_antrian': null})
        .eq('id_antrian', antrianId)
        .select();

    if (!context.mounted) return;
    showSnackbar(context, "Berhasil Membatalkan Reservasi");

    context.goNamed('HomePage');
  } catch (e) {
    showSnackbar(context, "Terjadi Kesalahan Tidak Terduga");
  }
}
