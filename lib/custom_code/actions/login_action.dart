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

Future loginAction(BuildContext context, String whatsappNumber,
    OtpRequestType otpRequestType, String adminId, String otpCode) async {
  final supabase = Supabase.instance.client;

  if (whatsappNumber.isEmpty) {
    return;
  }

  final formatWaNum = formatWhatsappForEmail(whatsappNumber);

  try {
    final responseVerifOtp = await WhatsappOtpVerifCall().call(
        whatsappNumber: whatsappNumber, adminUuid: adminId, otpCode: otpCode);

    final verifOtpStatus =
        WhatsappOtpVerifCall().status(responseVerifOtp.jsonBody);
    final verifOtpMessage =
        WhatsappOtpVerifCall().message(responseVerifOtp.jsonBody) ??
            "Terjadi Kesalahan";

    if (!context.mounted) return;
    if (!responseVerifOtp.succeeded ||
        verifOtpStatus != FFAppConstants.ApiSuccess) {
      showSnackbar(context, verifOtpMessage);
      return;
    }

    showSnackbar(context, verifOtpMessage);

    if (otpRequestType.name == OtpRequestType.Login.name) {
      final rotatePassword = await RotateAdminAuthPasswordCall()
          .call(whatsappNumber: formatIndonesiaWhatsappNumber(whatsappNumber));
      final newRotatePassword =
          RotateAdminAuthPasswordCall().password(rotatePassword.jsonBody);
      final rotatePasswordStatus =
          RotateAdminAuthPasswordCall().success(rotatePassword.jsonBody) ??
              false;

      if (!rotatePassword.succeeded ||
          !rotatePasswordStatus ||
          newRotatePassword == null) {
        if (!context.mounted) return;
        showSnackbar(context, "Terjadi Kesalahan Harap Login Ulang");
        context.goNamed('LoginPage');
        return;
      }

      await supabase.auth
          .signInWithPassword(email: formatWaNum, password: newRotatePassword);

      if (!context.mounted) return;
      showSnackbar(context, "Berhasil Login");
      context.goNamed('Homepage');
    } else {
      updateAdminWhatsappNumber(context, int.parse(whatsappNumber));
      if (!context.mounted) return;
      showSnackbar(context, "Berhasil update nomor whatsapp");
      context.goNamed('EditProfile');
    }
  } catch (e, stack) {
    debugPrint('Login OTP error: $e\n$stack');
    if (!context.mounted) return;
    showSnackbar(context, "Terjadi Kesalahan Harap Login Ulang");
    userLogout();
    context.goNamed('LoginPage');
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
