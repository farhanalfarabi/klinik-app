import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'input_otp_page_widget.dart' show InputOtpPageWidget;
import 'package:flutter/material.dart';

class InputOtpPageModel extends FlutterFlowModel<InputOtpPageWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldOtp widget.
  FocusNode? textFieldOtpFocusNode;
  TextEditingController? textFieldOtpTextController;
  String? Function(BuildContext, String?)? textFieldOtpTextControllerValidator;
  String? _textFieldOtpTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Masukkan kode otp disini... is required';
    }

    if (val.length < 6) {
      return 'Kode otp sepanjang 6 digit ';
    }
    if (val.length > 6) {
      return 'Kode otp sepanjang 6 digit';
    }

    return null;
  }

  // Stores action output result for [Validate Form] action in Button widget.
  bool? validateForm;

  @override
  void initState(BuildContext context) {
    textFieldOtpTextControllerValidator = _textFieldOtpTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldOtpFocusNode?.dispose();
    textFieldOtpTextController?.dispose();
  }

  /// Action blocks.
  /// Use this to request otp
  Future requestWhatsappOtp(
    BuildContext context, {
    required int? whatsappNumber,
    required OtpRequestType? otpRequestType,
  }) async {
    ApiCallResponse? apiResulthei;

    if (widget!.otpRequestType == OtpRequestType.Login) {
      apiResulthei = await KlinikkuApiGroup.whatsappOtpRequestRegisterCall.call(
        whatsappNumber: widget!.whatsappNumber,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            KlinikkuApiGroup.whatsappOtpRequestRegisterCall.massage(
              (apiResulthei.jsonBody ?? ''),
            )!,
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).secondary,
        ),
      );
    }
  }
}
