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

Future<String> generateOneTimePasswordForAuth(BuildContext context) async {
  final response = await GenerateOneTimePasswordCall().call();
  return GenerateOneTimePasswordCall().password(response.jsonBody)!;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
