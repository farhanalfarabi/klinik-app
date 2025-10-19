// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FilterAntrianStruct extends BaseStruct {
  FilterAntrianStruct({
    List<StatusAntrian>? statusAntrian,
    List<MetodeBayar>? metodePembayaran,
  })  : _statusAntrian = statusAntrian,
        _metodePembayaran = metodePembayaran;

  // "statusAntrian" field.
  List<StatusAntrian>? _statusAntrian;
  List<StatusAntrian> get statusAntrian => _statusAntrian ?? const [];
  set statusAntrian(List<StatusAntrian>? val) => _statusAntrian = val;

  void updateStatusAntrian(Function(List<StatusAntrian>) updateFn) {
    updateFn(_statusAntrian ??= []);
  }

  bool hasStatusAntrian() => _statusAntrian != null;

  // "metodePembayaran" field.
  List<MetodeBayar>? _metodePembayaran;
  List<MetodeBayar> get metodePembayaran => _metodePembayaran ?? const [];
  set metodePembayaran(List<MetodeBayar>? val) => _metodePembayaran = val;

  void updateMetodePembayaran(Function(List<MetodeBayar>) updateFn) {
    updateFn(_metodePembayaran ??= []);
  }

  bool hasMetodePembayaran() => _metodePembayaran != null;

  static FilterAntrianStruct fromMap(Map<String, dynamic> data) =>
      FilterAntrianStruct(
        statusAntrian: getEnumList<StatusAntrian>(data['statusAntrian']),
        metodePembayaran: getEnumList<MetodeBayar>(data['metodePembayaran']),
      );

  static FilterAntrianStruct? maybeFromMap(dynamic data) => data is Map
      ? FilterAntrianStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'statusAntrian': _statusAntrian?.map((e) => e.serialize()).toList(),
        'metodePembayaran':
            _metodePembayaran?.map((e) => e.serialize()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'statusAntrian': serializeParam(
          _statusAntrian,
          ParamType.Enum,
          isList: true,
        ),
        'metodePembayaran': serializeParam(
          _metodePembayaran,
          ParamType.Enum,
          isList: true,
        ),
      }.withoutNulls;

  static FilterAntrianStruct fromSerializableMap(Map<String, dynamic> data) =>
      FilterAntrianStruct(
        statusAntrian: deserializeParam<StatusAntrian>(
          data['statusAntrian'],
          ParamType.Enum,
          true,
        ),
        metodePembayaran: deserializeParam<MetodeBayar>(
          data['metodePembayaran'],
          ParamType.Enum,
          true,
        ),
      );

  @override
  String toString() => 'FilterAntrianStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is FilterAntrianStruct &&
        listEquality.equals(statusAntrian, other.statusAntrian) &&
        listEquality.equals(metodePembayaran, other.metodePembayaran);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([statusAntrian, metodePembayaran]);
}

FilterAntrianStruct createFilterAntrianStruct() => FilterAntrianStruct();
