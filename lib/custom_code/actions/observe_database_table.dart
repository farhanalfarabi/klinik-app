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

Future observeDatabaseTable(
    String tableName, Future Function() callbackAction) async {
  await unsubscribeDatabase(tableName);
  await Future.delayed(const Duration(milliseconds: 1000));
  await subscribeDatabase(tableName, callbackAction);
}
