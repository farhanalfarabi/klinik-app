import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// condition for gender card
  String _CardSelected = 'LakiLaki';
  String get CardSelected => _CardSelected;
  set CardSelected(String value) {
    _CardSelected = value;
  }

  List<String> _NamaPasien = [
    'Muhammad Kamal',
    'Setya Arya',
    'Diego Forlan',
    'Neymar Jr'
  ];
  List<String> get NamaPasien => _NamaPasien;
  set NamaPasien(List<String> value) {
    _NamaPasien = value;
  }

  void addToNamaPasien(String value) {
    NamaPasien.add(value);
  }

  void removeFromNamaPasien(String value) {
    NamaPasien.remove(value);
  }

  void removeAtIndexFromNamaPasien(int index) {
    NamaPasien.removeAt(index);
  }

  void updateNamaPasienAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    NamaPasien[index] = updateFn(_NamaPasien[index]);
  }

  void insertAtIndexInNamaPasien(int index, String value) {
    NamaPasien.insert(index, value);
  }

  DokterDataStruct _DokterDataState = DokterDataStruct();
  DokterDataStruct get DokterDataState => _DokterDataState;
  set DokterDataState(DokterDataStruct value) {
    _DokterDataState = value;
  }

  void updateDokterDataStateStruct(Function(DokterDataStruct) updateFn) {
    updateFn(_DokterDataState);
  }

  List<AntrianDataStruct> _AntrianDataState = [];
  List<AntrianDataStruct> get AntrianDataState => _AntrianDataState;
  set AntrianDataState(List<AntrianDataStruct> value) {
    _AntrianDataState = value;
  }

  void addToAntrianDataState(AntrianDataStruct value) {
    AntrianDataState.add(value);
  }

  void removeFromAntrianDataState(AntrianDataStruct value) {
    AntrianDataState.remove(value);
  }

  void removeAtIndexFromAntrianDataState(int index) {
    AntrianDataState.removeAt(index);
  }

  void updateAntrianDataStateAtIndex(
    int index,
    AntrianDataStruct Function(AntrianDataStruct) updateFn,
  ) {
    AntrianDataState[index] = updateFn(_AntrianDataState[index]);
  }

  void insertAtIndexInAntrianDataState(int index, AntrianDataStruct value) {
    AntrianDataState.insert(index, value);
  }

  FilterAntrianStruct _FilterAntrianState =
      FilterAntrianStruct.fromSerializableMap(
          jsonDecode('{\"statusAntrian\":\"[]\",\"metodePembayaran\":\"[]\"}'));
  FilterAntrianStruct get FilterAntrianState => _FilterAntrianState;
  set FilterAntrianState(FilterAntrianStruct value) {
    _FilterAntrianState = value;
  }

  void updateFilterAntrianStateStruct(Function(FilterAntrianStruct) updateFn) {
    updateFn(_FilterAntrianState);
  }
}
