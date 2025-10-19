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

Future splashScreenAction(BuildContext context) async {
  final supabase = Supabase.instance.client;
  Session? session = supabase.auth.currentSession;

  if (session == null) {
    context.goNamed('LoginPage');

    return;
  }

  if (session.isExpired) {
    if (!context.mounted) return;
    showSnackbar(context, "Sesi Anda Telah Berakhir Harap Login Ulang");
    context.goNamed('LoginPage');
    return;
  }

  String dokterId = session.user.id;
  try {
    final response =
        await supabase.from('dokter').select().eq('id', dokterId).maybeSingle();

    if (!context.mounted) return;
    if (response == null) {
      showSnackbar(context, "Gagal mendapatkan data akun anda");
      context.goNamed('LoginPage');
      return;
    }

    final adminData = DokterDataStruct.fromMap(response);

    if (!context.mounted) return;

    FFAppState().DokterDataState = adminData;
    context.goNamed('HomePage');
  } catch (e) {
    if (!context.mounted) return;
    showSnackbar(context, "Terjadi kesalahan mendapatkan data akun anda");
    context.goNamed('LoginPage');
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
