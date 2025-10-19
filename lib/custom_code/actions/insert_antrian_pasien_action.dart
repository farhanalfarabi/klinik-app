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

Future insertAntrianPasienAction(
    BuildContext context,
    int? sesiSelectedIndex,
    FormDataAnakStruct dataAnak,
    FormDataKandunganStruct dataKandungan,
    String userId) async {
  final supabase = Supabase.instance.client;
  final now = DateTime.now();
  final dataDokter = FFAppState().DokterDataState;

  try {
    if (sesiSelectedIndex == null || sesiSelectedIndex == -1) {
      if (!context.mounted) return;
      showSnackbar(context, 'Harap memilih sesi dan mengisi form');
      return;
    }

    final selectedOperasional = dataDokter.operasional
        .where((e) => e.hari == cekHariSekarang(now))
        .toList()
        .elementAtOrNull(sesiSelectedIndex);

    if (selectedOperasional == null) {
      showSnackbar(context, 'Sesi yang dipilih tidak valid');
      return;
    }

    Map<String, dynamic>? responsePasien;

    if (dataAnak.nama.isNotEmpty) {
      responsePasien = await supabase
          .from('pasien')
          .insert({
            'id_user': userId,
            'nama_pasien': dataAnak.nama,
            'gender': dataAnak.gender!.name,
            'tanggal_lahir': dataAnak.tanggalLahir!.toIso8601String(),
            'jenis_pasien': DokterSpesialis.Anak.name,
            'keluhan': dataAnak.keluhan
          })
          .select()
          .single();
    }

    if (dataKandungan.nama.isNotEmpty) {
      responsePasien = await supabase
          .from('pasien')
          .insert({
            'id_user': userId,
            'nama_pasien': dataKandungan.nama,
            'gender': Gender.Perempuan.name,
            'tanggal_lahir': dataKandungan.tanggalLahir!.toIso8601String(),
            'jenis_pasien': DokterSpesialis.Kandungan.name,
            'keluhan': dataKandungan.keluhan
          })
          .select()
          .single();
    }

    final idPasien = responsePasien!['id_pasien']; //bikin null check

    final responseAntrian = await supabase
        .from('antrian')
        .insert({
          'id_dokter': dataDokter.idDokter,
          'id_user': userId,
          'id_pasien': idPasien,
          'id_sesi': selectedOperasional.sesi,
          'tanggal_daftar': now.toIso8601String(),
          'tanggal_berobat': DateFormat('yyyy-MM-dd').format(now),
          'waktu_tiba': DateFormat.Hms().format(now),
          'metode_bayar': MetodeBayar.Pending.name,
          'status_antrian': StatusAntrian.Di_Tempat.name,
        })
        .select()
        .single();

    if (!context.mounted) return;

    await _generateQueueNumber(context, responseAntrian['id_antrian'],
        dataDokter.idDokter, sesiSelectedIndex);
    if (!context.mounted) return;
    showSnackbar(context, "Berhasil membuat data antrian");
    context.goNamed('Homepage');
  } catch (e) {
    _handleError(context, e);
  }
}

Future<void> _generateQueueNumber(
    BuildContext context, int idAntrian, int idDokter, int idSesi) async {
  try {
    final response = await GenerateNomorAntrianCall().call(
        idAntrian: idAntrian,
        idDokter: idDokter,
        idSesi: idSesi,
        metodeBayar: MetodeBayar.Free_Admin.name,
        tanggalBerobat: dateTimeAtMidNight(DateTime.now()).toIso8601String(),
        antrianStatus: StatusAntrian.Di_Tempat.name);

    if (!response.succeeded) {
      debugPrint("gagal ${response.bodyText}");
      throw Exception('Gagal generate nomor antrian');
    }
  } catch (e) {
    debugPrint("Gagal generate nomor antrian $e");
    throw Exception('Gagal generate nomor antrian');
  }
}

void _handleError(BuildContext context, dynamic error) {
  if (!context.mounted) return;

  final errorMessage = error is Exception
      ? error.toString().replaceAll('Exception: ', '')
      : error.toString();

  debugPrint("errr here $errorMessage");
  showSnackbar(
      context, 'Terjadi kesalahan saat mendaftarkan antrian: $errorMessage');
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
