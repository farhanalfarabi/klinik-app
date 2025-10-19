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

import 'package:intl/intl.dart';

Future masukAntrianAction(
  BuildContext context,
  String antrianId,
) async {
  final supabase = Supabase.instance.client;
  final now = DateTime.now();

  try {
    await supabase.from('antrian').update({
      'status_antrian': StatusAntrian.Masuk.name,
      'waktu_masuk': DateFormat.Hms().format(now)
    }).eq('id', antrianId);

    if (!context.mounted) return;
    showSnackbar(context, 'Success');
  } catch (e) {
    showSnackbar(context, 'Terjadi kesalahan tidak terduga');
  }
}
