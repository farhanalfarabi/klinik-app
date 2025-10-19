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

Future registerAction(
    BuildContext context,
    String whatsappNumber,
    String email,
    String name,
    Gender gender,
    DateTime tanggalLahir,
    String kota,
    DokterSpesialis spesialis,
    String alamat) async {
  final supabase = Supabase.instance.client;
  final waNumEmail = formatWhatsappForEmail(whatsappNumber);

  try {
    // Cek apakah dokter dengan nomor HP atau email sudah terdaftar
    final existingAdmin = await supabase
        .from('dokter')
        .select()
        .or('hp.eq.$whatsappNumber,email.eq.$email')
        .maybeSingle();

    if (!context.mounted) return;

    if (existingAdmin != null) {
      showSnackbar(context,
          "Akun dengan alamat email dan nomor tersebut sudah digunakan");
      return;
    }

    final passwordForAuth = await generateOneTimePasswordForAuth(context);

    // Daftarkan dokter ke auth Supabase
    // ini harus di test jika sebelum di signout dia error padahal sudah terinsert di auth
    final signUpResponse = await supabase.auth.signUp(
      password: passwordForAuth,
      email: waNumEmail,
    );

    if (signUpResponse.user == null) {
      if (!context.mounted) return;
      showSnackbar(context, "Gagal membuat akun, silakan coba lagi.");
      return;
    }

    // Insert data dokter
    await supabase.from('dokter').insert({
      'uuid': signUpResponse.user!.id,
      'nama': name,
      'hp': whatsappNumber,
      'email': email,
      'gender': gender.name,
      'spesialis': spesialis.name,
      'kota': kota,
      'alamat': alamat
    });

    if (!context.mounted) return;

    showSnackbar(context, "Akun berhasil dibuat");
    supabase.auth.signOut(); //langsung sign out agar tidak menyimpan session
    context.goNamed('LoginPage');
  } catch (e, stack) {
    debugPrint('Register error: $e\n$stack');
    if (context.mounted) {
      showSnackbar(context, "Terjadi kesalahan tidak terduga");
    }
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
