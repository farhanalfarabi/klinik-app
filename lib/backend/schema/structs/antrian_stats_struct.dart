// ignore_for_file: unnecessary_getters_setters


import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AntrianStatsStruct extends BaseStruct {
  AntrianStatsStruct({
    DateTime? date,
    List<AntrianDataStruct>? antrianData,
  })  : _date = date,
        _antrianData = antrianData;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  set date(DateTime? val) => _date = val;

  bool hasDate() => _date != null;

  // "antrianData" field.
  List<AntrianDataStruct>? _antrianData;
  List<AntrianDataStruct> get antrianData => _antrianData ?? const [];
  set antrianData(List<AntrianDataStruct>? val) => _antrianData = val;

  void updateAntrianData(Function(List<AntrianDataStruct>) updateFn) {
    updateFn(_antrianData ??= []);
  }

  bool hasAntrianData() => _antrianData != null;

  static AntrianStatsStruct fromMap(Map<String, dynamic> data) =>
      AntrianStatsStruct(
        date: data['date'] as DateTime?,
        antrianData: getStructList(
          data['antrianData'],
          AntrianDataStruct.fromMap,
        ),
      );

  static AntrianStatsStruct? maybeFromMap(dynamic data) => data is Map
      ? AntrianStatsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'date': _date,
        'antrianData': _antrianData?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'date': serializeParam(
          _date,
          ParamType.DateTime,
        ),
        'antrianData': serializeParam(
          _antrianData,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static AntrianStatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      AntrianStatsStruct(
        date: deserializeParam(
          data['date'],
          ParamType.DateTime,
          false,
        ),
        antrianData: deserializeStructParam<AntrianDataStruct>(
          data['antrianData'],
          ParamType.DataStruct,
          true,
          structBuilder: AntrianDataStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'AntrianStatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is AntrianStatsStruct &&
        date == other.date &&
        listEquality.equals(antrianData, other.antrianData);
  }

  @override
  int get hashCode => const ListEquality().hash([date, antrianData]);
}

AntrianStatsStruct createAntrianStatsStruct({
  DateTime? date,
}) =>
    AntrianStatsStruct(
      date: date,
    );
