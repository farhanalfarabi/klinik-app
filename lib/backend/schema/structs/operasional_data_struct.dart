// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OperasionalDataStruct extends BaseStruct {
  OperasionalDataStruct({
    int? idOps,
    int? idDokter,
    HariOperasional? hari,
    StatusOperasional? status,
    int? sesi,
    DateTime? jamMulai,
    DateTime? jamSelesai,
    int? kuotaAntrian,
    StatusKuotaOperasional? statusKuota,
    String? kodeOperasional,
    int? defaultKuotaAntrian,
  })  : _idOps = idOps,
        _idDokter = idDokter,
        _hari = hari,
        _status = status,
        _sesi = sesi,
        _jamMulai = jamMulai,
        _jamSelesai = jamSelesai,
        _kuotaAntrian = kuotaAntrian,
        _statusKuota = statusKuota,
        _kodeOperasional = kodeOperasional,
        _defaultKuotaAntrian = defaultKuotaAntrian;

  // "id_ops" field.
  int? _idOps;
  int get idOps => _idOps ?? 0;
  set idOps(int? val) => _idOps = val;

  void incrementIdOps(int amount) => idOps = idOps + amount;

  bool hasIdOps() => _idOps != null;

  // "id_dokter" field.
  int? _idDokter;
  int get idDokter => _idDokter ?? 0;
  set idDokter(int? val) => _idDokter = val;

  void incrementIdDokter(int amount) => idDokter = idDokter + amount;

  bool hasIdDokter() => _idDokter != null;

  // "hari" field.
  HariOperasional? _hari;
  HariOperasional? get hari => _hari;
  set hari(HariOperasional? val) => _hari = val;

  bool hasHari() => _hari != null;

  // "status" field.
  StatusOperasional? _status;
  StatusOperasional? get status => _status;
  set status(StatusOperasional? val) => _status = val;

  bool hasStatus() => _status != null;

  // "sesi" field.
  int? _sesi;
  int get sesi => _sesi ?? 0;
  set sesi(int? val) => _sesi = val;

  void incrementSesi(int amount) => sesi = sesi + amount;

  bool hasSesi() => _sesi != null;

  // "jam_mulai" field.
  DateTime? _jamMulai;
  DateTime? get jamMulai => _jamMulai;
  set jamMulai(DateTime? val) => _jamMulai = val;

  bool hasJamMulai() => _jamMulai != null;

  // "jam_selesai" field.
  DateTime? _jamSelesai;
  DateTime? get jamSelesai => _jamSelesai;
  set jamSelesai(DateTime? val) => _jamSelesai = val;

  bool hasJamSelesai() => _jamSelesai != null;

  // "kuota_antrian" field.
  int? _kuotaAntrian;
  int get kuotaAntrian => _kuotaAntrian ?? 0;
  set kuotaAntrian(int? val) => _kuotaAntrian = val;

  void incrementKuotaAntrian(int amount) =>
      kuotaAntrian = kuotaAntrian + amount;

  bool hasKuotaAntrian() => _kuotaAntrian != null;

  // "status_kuota" field.
  StatusKuotaOperasional? _statusKuota;
  StatusKuotaOperasional? get statusKuota => _statusKuota;
  set statusKuota(StatusKuotaOperasional? val) => _statusKuota = val;

  bool hasStatusKuota() => _statusKuota != null;

  // "kode_operasional" field.
  String? _kodeOperasional;
  String get kodeOperasional => _kodeOperasional ?? '';
  set kodeOperasional(String? val) => _kodeOperasional = val;

  bool hasKodeOperasional() => _kodeOperasional != null;

  // "default_kuota_antrian" field.
  int? _defaultKuotaAntrian;
  int get defaultKuotaAntrian => _defaultKuotaAntrian ?? 0;
  set defaultKuotaAntrian(int? val) => _defaultKuotaAntrian = val;

  void incrementDefaultKuotaAntrian(int amount) =>
      defaultKuotaAntrian = defaultKuotaAntrian + amount;

  bool hasDefaultKuotaAntrian() => _defaultKuotaAntrian != null;

  static OperasionalDataStruct fromMap(Map<String, dynamic> data) =>
      OperasionalDataStruct(
        idOps: castToType<int>(data['id_ops']),
        idDokter: castToType<int>(data['id_dokter']),
        hari: data['hari'] is HariOperasional
            ? data['hari']
            : deserializeEnum<HariOperasional>(data['hari']),
        status: data['status'] is StatusOperasional
            ? data['status']
            : deserializeEnum<StatusOperasional>(data['status']),
        sesi: castToType<int>(data['sesi']),
        jamMulai: data['jam_mulai'] as DateTime?,
        jamSelesai: data['jam_selesai'] as DateTime?,
        kuotaAntrian: castToType<int>(data['kuota_antrian']),
        statusKuota: data['status_kuota'] is StatusKuotaOperasional
            ? data['status_kuota']
            : deserializeEnum<StatusKuotaOperasional>(data['status_kuota']),
        kodeOperasional: data['kode_operasional'] as String?,
        defaultKuotaAntrian: castToType<int>(data['default_kuota_antrian']),
      );

  static OperasionalDataStruct? maybeFromMap(dynamic data) => data is Map
      ? OperasionalDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_ops': _idOps,
        'id_dokter': _idDokter,
        'hari': _hari?.serialize(),
        'status': _status?.serialize(),
        'sesi': _sesi,
        'jam_mulai': _jamMulai,
        'jam_selesai': _jamSelesai,
        'kuota_antrian': _kuotaAntrian,
        'status_kuota': _statusKuota?.serialize(),
        'kode_operasional': _kodeOperasional,
        'default_kuota_antrian': _defaultKuotaAntrian,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_ops': serializeParam(
          _idOps,
          ParamType.int,
        ),
        'id_dokter': serializeParam(
          _idDokter,
          ParamType.int,
        ),
        'hari': serializeParam(
          _hari,
          ParamType.Enum,
        ),
        'status': serializeParam(
          _status,
          ParamType.Enum,
        ),
        'sesi': serializeParam(
          _sesi,
          ParamType.int,
        ),
        'jam_mulai': serializeParam(
          _jamMulai,
          ParamType.DateTime,
        ),
        'jam_selesai': serializeParam(
          _jamSelesai,
          ParamType.DateTime,
        ),
        'kuota_antrian': serializeParam(
          _kuotaAntrian,
          ParamType.int,
        ),
        'status_kuota': serializeParam(
          _statusKuota,
          ParamType.Enum,
        ),
        'kode_operasional': serializeParam(
          _kodeOperasional,
          ParamType.String,
        ),
        'default_kuota_antrian': serializeParam(
          _defaultKuotaAntrian,
          ParamType.int,
        ),
      }.withoutNulls;

  static OperasionalDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      OperasionalDataStruct(
        idOps: deserializeParam(
          data['id_ops'],
          ParamType.int,
          false,
        ),
        idDokter: deserializeParam(
          data['id_dokter'],
          ParamType.int,
          false,
        ),
        hari: deserializeParam<HariOperasional>(
          data['hari'],
          ParamType.Enum,
          false,
        ),
        status: deserializeParam<StatusOperasional>(
          data['status'],
          ParamType.Enum,
          false,
        ),
        sesi: deserializeParam(
          data['sesi'],
          ParamType.int,
          false,
        ),
        jamMulai: deserializeParam(
          data['jam_mulai'],
          ParamType.DateTime,
          false,
        ),
        jamSelesai: deserializeParam(
          data['jam_selesai'],
          ParamType.DateTime,
          false,
        ),
        kuotaAntrian: deserializeParam(
          data['kuota_antrian'],
          ParamType.int,
          false,
        ),
        statusKuota: deserializeParam<StatusKuotaOperasional>(
          data['status_kuota'],
          ParamType.Enum,
          false,
        ),
        kodeOperasional: deserializeParam(
          data['kode_operasional'],
          ParamType.String,
          false,
        ),
        defaultKuotaAntrian: deserializeParam(
          data['default_kuota_antrian'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'OperasionalDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OperasionalDataStruct &&
        idOps == other.idOps &&
        idDokter == other.idDokter &&
        hari == other.hari &&
        status == other.status &&
        sesi == other.sesi &&
        jamMulai == other.jamMulai &&
        jamSelesai == other.jamSelesai &&
        kuotaAntrian == other.kuotaAntrian &&
        statusKuota == other.statusKuota &&
        kodeOperasional == other.kodeOperasional &&
        defaultKuotaAntrian == other.defaultKuotaAntrian;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idOps,
        idDokter,
        hari,
        status,
        sesi,
        jamMulai,
        jamSelesai,
        kuotaAntrian,
        statusKuota,
        kodeOperasional,
        defaultKuotaAntrian
      ]);
}

OperasionalDataStruct createOperasionalDataStruct({
  int? idOps,
  int? idDokter,
  HariOperasional? hari,
  StatusOperasional? status,
  int? sesi,
  DateTime? jamMulai,
  DateTime? jamSelesai,
  int? kuotaAntrian,
  StatusKuotaOperasional? statusKuota,
  String? kodeOperasional,
  int? defaultKuotaAntrian,
}) =>
    OperasionalDataStruct(
      idOps: idOps,
      idDokter: idDokter,
      hari: hari,
      status: status,
      sesi: sesi,
      jamMulai: jamMulai,
      jamSelesai: jamSelesai,
      kuotaAntrian: kuotaAntrian,
      statusKuota: statusKuota,
      kodeOperasional: kodeOperasional,
      defaultKuotaAntrian: defaultKuotaAntrian,
    );
