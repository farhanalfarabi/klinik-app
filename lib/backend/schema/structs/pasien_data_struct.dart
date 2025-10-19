// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PasienDataStruct extends BaseStruct {
  PasienDataStruct({
    int? idPasien,
    String? namaPasien,
    Gender? gender,
    DateTime? tanggalLahir,
    DokterSpesialis? jenisPasien,
    String? idUser,
    String? keluhan,
  })  : _idPasien = idPasien,
        _namaPasien = namaPasien,
        _gender = gender,
        _tanggalLahir = tanggalLahir,
        _jenisPasien = jenisPasien,
        _idUser = idUser,
        _keluhan = keluhan;

  // "id_pasien" field.
  int? _idPasien;
  int get idPasien => _idPasien ?? 0;
  set idPasien(int? val) => _idPasien = val;

  void incrementIdPasien(int amount) => idPasien = idPasien + amount;

  bool hasIdPasien() => _idPasien != null;

  // "nama_pasien" field.
  String? _namaPasien;
  String get namaPasien => _namaPasien ?? '';
  set namaPasien(String? val) => _namaPasien = val;

  bool hasNamaPasien() => _namaPasien != null;

  // "gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  set gender(Gender? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "tanggal_lahir" field.
  DateTime? _tanggalLahir;
  DateTime? get tanggalLahir => _tanggalLahir;
  set tanggalLahir(DateTime? val) => _tanggalLahir = val;

  bool hasTanggalLahir() => _tanggalLahir != null;

  // "jenis_pasien" field.
  DokterSpesialis? _jenisPasien;
  DokterSpesialis? get jenisPasien => _jenisPasien;
  set jenisPasien(DokterSpesialis? val) => _jenisPasien = val;

  bool hasJenisPasien() => _jenisPasien != null;

  // "id_user" field.
  String? _idUser;
  String get idUser => _idUser ?? '';
  set idUser(String? val) => _idUser = val;

  bool hasIdUser() => _idUser != null;

  // "keluhan" field.
  String? _keluhan;
  String get keluhan => _keluhan ?? '';
  set keluhan(String? val) => _keluhan = val;

  bool hasKeluhan() => _keluhan != null;

  static PasienDataStruct fromMap(Map<String, dynamic> data) =>
      PasienDataStruct(
        idPasien: castToType<int>(data['id_pasien']),
        namaPasien: data['nama_pasien'] as String?,
        gender: data['gender'] is Gender
            ? data['gender']
            : deserializeEnum<Gender>(data['gender']),
        tanggalLahir: data['tanggal_lahir'] as DateTime?,
        jenisPasien: data['jenis_pasien'] is DokterSpesialis
            ? data['jenis_pasien']
            : deserializeEnum<DokterSpesialis>(data['jenis_pasien']),
        idUser: data['id_user'] as String?,
        keluhan: data['keluhan'] as String?,
      );

  static PasienDataStruct? maybeFromMap(dynamic data) => data is Map
      ? PasienDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_pasien': _idPasien,
        'nama_pasien': _namaPasien,
        'gender': _gender?.serialize(),
        'tanggal_lahir': _tanggalLahir,
        'jenis_pasien': _jenisPasien?.serialize(),
        'id_user': _idUser,
        'keluhan': _keluhan,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_pasien': serializeParam(
          _idPasien,
          ParamType.int,
        ),
        'nama_pasien': serializeParam(
          _namaPasien,
          ParamType.String,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.Enum,
        ),
        'tanggal_lahir': serializeParam(
          _tanggalLahir,
          ParamType.DateTime,
        ),
        'jenis_pasien': serializeParam(
          _jenisPasien,
          ParamType.Enum,
        ),
        'id_user': serializeParam(
          _idUser,
          ParamType.String,
        ),
        'keluhan': serializeParam(
          _keluhan,
          ParamType.String,
        ),
      }.withoutNulls;

  static PasienDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      PasienDataStruct(
        idPasien: deserializeParam(
          data['id_pasien'],
          ParamType.int,
          false,
        ),
        namaPasien: deserializeParam(
          data['nama_pasien'],
          ParamType.String,
          false,
        ),
        gender: deserializeParam<Gender>(
          data['gender'],
          ParamType.Enum,
          false,
        ),
        tanggalLahir: deserializeParam(
          data['tanggal_lahir'],
          ParamType.DateTime,
          false,
        ),
        jenisPasien: deserializeParam<DokterSpesialis>(
          data['jenis_pasien'],
          ParamType.Enum,
          false,
        ),
        idUser: deserializeParam(
          data['id_user'],
          ParamType.String,
          false,
        ),
        keluhan: deserializeParam(
          data['keluhan'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PasienDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PasienDataStruct &&
        idPasien == other.idPasien &&
        namaPasien == other.namaPasien &&
        gender == other.gender &&
        tanggalLahir == other.tanggalLahir &&
        jenisPasien == other.jenisPasien &&
        idUser == other.idUser &&
        keluhan == other.keluhan;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idPasien,
        namaPasien,
        gender,
        tanggalLahir,
        jenisPasien,
        idUser,
        keluhan
      ]);
}

PasienDataStruct createPasienDataStruct({
  int? idPasien,
  String? namaPasien,
  Gender? gender,
  DateTime? tanggalLahir,
  DokterSpesialis? jenisPasien,
  String? idUser,
  String? keluhan,
}) =>
    PasienDataStruct(
      idPasien: idPasien,
      namaPasien: namaPasien,
      gender: gender,
      tanggalLahir: tanggalLahir,
      jenisPasien: jenisPasien,
      idUser: idUser,
      keluhan: keluhan,
    );
