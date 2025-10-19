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

import 'package:admin_klinik_app/backend/api_requests/api_calls.dart';

Future handleAntrianPayment(BuildContext context, AntrianDataStruct antrianData,
    MetodeBayar metodeBayar) async {
  try {
    final response = await GenerateNomorAntrianCall().call(
        idAntrian: antrianData.idAntrian,
        idDokter: antrianData.idDokter,
        idSesi: antrianData.idSesi,
        tanggalBerobat:
            dateTimeAtMidNight(antrianData.tanggalBerobat!).toIso8601String(),
        metodeBayar: metodeBayar.name,
        antrianStatus: StatusAntrian.Otw.name);

    if (!context.mounted) return;
    debugPrint("err 1 ${response.bodyText}");
    debugPrint("err 2 ${response.exceptionMessage}");
    if (!response.succeeded) {
      showSnackbar(
          context, "Maaf terjadi kesalahan pembayaran, harap hubungi admin");
      return;
    }

    showSnackbar(context,
        'Berhasil mengubah metode pembayaran menjadi ${metodeBayar.name}');
    context.goNamed('Homepage');
  } catch (e) {
    showSnackbar(context, 'Maaf Terjadi Kesalahan: $e');
  }
}
