// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DokterDataStruct extends BaseStruct {
  DokterDataStruct({
    int? idDokter,
    String? nama,
    int? hp,
    String? email,
    Gender? gender,
    DokterSpesialis? spesialis,
    String? kota,
    String? alamat,
    DokterStatusHarian? statusHarian,
    String? kodeDokter,
    String? uuid,
    List<OperasionalDataStruct>? operasional,
    String? alasanKetidakhadiran,
  })  : _idDokter = idDokter,
        _nama = nama,
        _hp = hp,
        _email = email,
        _gender = gender,
        _spesialis = spesialis,
        _kota = kota,
        _alamat = alamat,
        _statusHarian = statusHarian,
        _kodeDokter = kodeDokter,
        _uuid = uuid,
        _operasional = operasional,
        _alasanKetidakhadiran = alasanKetidakhadiran;

  // "id_dokter" field.
  int? _idDokter;
  int get idDokter => _idDokter ?? 0;
  set idDokter(int? val) => _idDokter = val;

  void incrementIdDokter(int amount) => idDokter = idDokter + amount;

  bool hasIdDokter() => _idDokter != null;

  // "nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  set nama(String? val) => _nama = val;

  bool hasNama() => _nama != null;

  // "hp" field.
  int? _hp;
  int get hp => _hp ?? 0;
  set hp(int? val) => _hp = val;

  void incrementHp(int amount) => hp = hp + amount;

  bool hasHp() => _hp != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  set gender(Gender? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "spesialis" field.
  DokterSpesialis? _spesialis;
  DokterSpesialis? get spesialis => _spesialis;
  set spesialis(DokterSpesialis? val) => _spesialis = val;

  bool hasSpesialis() => _spesialis != null;

  // "kota" field.
  String? _kota;
  String get kota => _kota ?? '';
  set kota(String? val) => _kota = val;

  bool hasKota() => _kota != null;

  // "alamat" field.
  String? _alamat;
  String get alamat => _alamat ?? '';
  set alamat(String? val) => _alamat = val;

  bool hasAlamat() => _alamat != null;

  // "status_harian" field.
  DokterStatusHarian? _statusHarian;
  DokterStatusHarian? get statusHarian => _statusHarian;
  set statusHarian(DokterStatusHarian? val) => _statusHarian = val;

  bool hasStatusHarian() => _statusHarian != null;

  // "kode_dokter" field.
  String? _kodeDokter;
  String get kodeDokter => _kodeDokter ?? '';
  set kodeDokter(String? val) => _kodeDokter = val;

  bool hasKodeDokter() => _kodeDokter != null;

  // "uuid" field.
  String? _uuid;
  String get uuid => _uuid ?? '';
  set uuid(String? val) => _uuid = val;

  bool hasUuid() => _uuid != null;

  // "operasional" field.
  List<OperasionalDataStruct>? _operasional;
  List<OperasionalDataStruct> get operasional => _operasional ?? const [];
  set operasional(List<OperasionalDataStruct>? val) => _operasional = val;

  void updateOperasional(Function(List<OperasionalDataStruct>) updateFn) {
    updateFn(_operasional ??= []);
  }

  bool hasOperasional() => _operasional != null;

  // "alasan_ketidakhadiran" field.
  String? _alasanKetidakhadiran;
  String get alasanKetidakhadiran => _alasanKetidakhadiran ?? '';
  set alasanKetidakhadiran(String? val) => _alasanKetidakhadiran = val;

  bool hasAlasanKetidakhadiran() => _alasanKetidakhadiran != null;

  static DokterDataStruct fromMap(Map<String, dynamic> data) =>
      DokterDataStruct(
        idDokter: castToType<int>(data['id_dokter']),
        nama: data['nama'] as String?,
        hp: castToType<int>(data['hp']),
        email: data['email'] as String?,
        gender: data['gender'] is Gender
            ? data['gender']
            : deserializeEnum<Gender>(data['gender']),
        spesialis: data['spesialis'] is DokterSpesialis
            ? data['spesialis']
            : deserializeEnum<DokterSpesialis>(data['spesialis']),
        kota: data['kota'] as String?,
        alamat: data['alamat'] as String?,
        statusHarian: data['status_harian'] is DokterStatusHarian
            ? data['status_harian']
            : deserializeEnum<DokterStatusHarian>(data['status_harian']),
        kodeDokter: data['kode_dokter'] as String?,
        uuid: data['uuid'] as String?,
        operasional: getStructList(
          data['operasional'],
          OperasionalDataStruct.fromMap,
        ),
        alasanKetidakhadiran: data['alasan_ketidakhadiran'] as String?,
      );

  static DokterDataStruct? maybeFromMap(dynamic data) => data is Map
      ? DokterDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_dokter': _idDokter,
        'nama': _nama,
        'hp': _hp,
        'email': _email,
        'gender': _gender?.serialize(),
        'spesialis': _spesialis?.serialize(),
        'kota': _kota,
        'alamat': _alamat,
        'status_harian': _statusHarian?.serialize(),
        'kode_dokter': _kodeDokter,
        'uuid': _uuid,
        'operasional': _operasional?.map((e) => e.toMap()).toList(),
        'alasan_ketidakhadiran': _alasanKetidakhadiran,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_dokter': serializeParam(
          _idDokter,
          ParamType.int,
        ),
        'nama': serializeParam(
          _nama,
          ParamType.String,
        ),
        'hp': serializeParam(
          _hp,
          ParamType.int,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.Enum,
        ),
        'spesialis': serializeParam(
          _spesialis,
          ParamType.Enum,
        ),
        'kota': serializeParam(
          _kota,
          ParamType.String,
        ),
        'alamat': serializeParam(
          _alamat,
          ParamType.String,
        ),
        'status_harian': serializeParam(
          _statusHarian,
          ParamType.Enum,
        ),
        'kode_dokter': serializeParam(
          _kodeDokter,
          ParamType.String,
        ),
        'uuid': serializeParam(
          _uuid,
          ParamType.String,
        ),
        'operasional': serializeParam(
          _operasional,
          ParamType.DataStruct,
          isList: true,
        ),
        'alasan_ketidakhadiran': serializeParam(
          _alasanKetidakhadiran,
          ParamType.String,
        ),
      }.withoutNulls;

  static DokterDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      DokterDataStruct(
        idDokter: deserializeParam(
          data['id_dokter'],
          ParamType.int,
          false,
        ),
        nama: deserializeParam(
          data['nama'],
          ParamType.String,
          false,
        ),
        hp: deserializeParam(
          data['hp'],
          ParamType.int,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        gender: deserializeParam<Gender>(
          data['gender'],
          ParamType.Enum,
          false,
        ),
        spesialis: deserializeParam<DokterSpesialis>(
          data['spesialis'],
          ParamType.Enum,
          false,
        ),
        kota: deserializeParam(
          data['kota'],
          ParamType.String,
          false,
        ),
        alamat: deserializeParam(
          data['alamat'],
          ParamType.String,
          false,
        ),
        statusHarian: deserializeParam<DokterStatusHarian>(
          data['status_harian'],
          ParamType.Enum,
          false,
        ),
        kodeDokter: deserializeParam(
          data['kode_dokter'],
          ParamType.String,
          false,
        ),
        uuid: deserializeParam(
          data['uuid'],
          ParamType.String,
          false,
        ),
        operasional: deserializeStructParam<OperasionalDataStruct>(
          data['operasional'],
          ParamType.DataStruct,
          true,
          structBuilder: OperasionalDataStruct.fromSerializableMap,
        ),
        alasanKetidakhadiran: deserializeParam(
          data['alasan_ketidakhadiran'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DokterDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is DokterDataStruct &&
        idDokter == other.idDokter &&
        nama == other.nama &&
        hp == other.hp &&
        email == other.email &&
        gender == other.gender &&
        spesialis == other.spesialis &&
        kota == other.kota &&
        alamat == other.alamat &&
        statusHarian == other.statusHarian &&
        kodeDokter == other.kodeDokter &&
        uuid == other.uuid &&
        listEquality.equals(operasional, other.operasional) &&
        alasanKetidakhadiran == other.alasanKetidakhadiran;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idDokter,
        nama,
        hp,
        email,
        gender,
        spesialis,
        kota,
        alamat,
        statusHarian,
        kodeDokter,
        uuid,
        operasional,
        alasanKetidakhadiran
      ]);
}

DokterDataStruct createDokterDataStruct({
  int? idDokter,
  String? nama,
  int? hp,
  String? email,
  Gender? gender,
  DokterSpesialis? spesialis,
  String? kota,
  String? alamat,
  DokterStatusHarian? statusHarian,
  String? kodeDokter,
  String? uuid,
  String? alasanKetidakhadiran,
}) =>
    DokterDataStruct(
      idDokter: idDokter,
      nama: nama,
      hp: hp,
      email: email,
      gender: gender,
      spesialis: spesialis,
      kota: kota,
      alamat: alamat,
      statusHarian: statusHarian,
      kodeDokter: kodeDokter,
      uuid: uuid,
      alasanKetidakhadiran: alasanKetidakhadiran,
    );
