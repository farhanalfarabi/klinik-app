// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FormDataAnakStruct extends BaseStruct {
  FormDataAnakStruct({
    String? nama,
    Gender? gender,
    String? keluhan,
    DateTime? tanggalLahir,
    int? sesiSelectedIndex,
  })  : _nama = nama,
        _gender = gender,
        _keluhan = keluhan,
        _tanggalLahir = tanggalLahir,
        _sesiSelectedIndex = sesiSelectedIndex;

  // "nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  set nama(String? val) => _nama = val;

  bool hasNama() => _nama != null;

  // "gender" field.
  Gender? _gender;
  Gender? get gender => _gender;
  set gender(Gender? val) => _gender = val;

  bool hasGender() => _gender != null;

  // "keluhan" field.
  String? _keluhan;
  String get keluhan => _keluhan ?? '';
  set keluhan(String? val) => _keluhan = val;

  bool hasKeluhan() => _keluhan != null;

  // "tanggalLahir" field.
  DateTime? _tanggalLahir;
  DateTime? get tanggalLahir => _tanggalLahir;
  set tanggalLahir(DateTime? val) => _tanggalLahir = val;

  bool hasTanggalLahir() => _tanggalLahir != null;

  // "sesiSelectedIndex" field.
  int? _sesiSelectedIndex;
  int get sesiSelectedIndex => _sesiSelectedIndex ?? -1;
  set sesiSelectedIndex(int? val) => _sesiSelectedIndex = val;

  void incrementSesiSelectedIndex(int amount) =>
      sesiSelectedIndex = sesiSelectedIndex + amount;

  bool hasSesiSelectedIndex() => _sesiSelectedIndex != null;

  static FormDataAnakStruct fromMap(Map<String, dynamic> data) =>
      FormDataAnakStruct(
        nama: data['nama'] as String?,
        gender: data['gender'] is Gender
            ? data['gender']
            : deserializeEnum<Gender>(data['gender']),
        keluhan: data['keluhan'] as String?,
        tanggalLahir: data['tanggalLahir'] as DateTime?,
        sesiSelectedIndex: castToType<int>(data['sesiSelectedIndex']),
      );

  static FormDataAnakStruct? maybeFromMap(dynamic data) => data is Map
      ? FormDataAnakStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nama': _nama,
        'gender': _gender?.serialize(),
        'keluhan': _keluhan,
        'tanggalLahir': _tanggalLahir,
        'sesiSelectedIndex': _sesiSelectedIndex,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nama': serializeParam(
          _nama,
          ParamType.String,
        ),
        'gender': serializeParam(
          _gender,
          ParamType.Enum,
        ),
        'keluhan': serializeParam(
          _keluhan,
          ParamType.String,
        ),
        'tanggalLahir': serializeParam(
          _tanggalLahir,
          ParamType.DateTime,
        ),
        'sesiSelectedIndex': serializeParam(
          _sesiSelectedIndex,
          ParamType.int,
        ),
      }.withoutNulls;

  static FormDataAnakStruct fromSerializableMap(Map<String, dynamic> data) =>
      FormDataAnakStruct(
        nama: deserializeParam(
          data['nama'],
          ParamType.String,
          false,
        ),
        gender: deserializeParam<Gender>(
          data['gender'],
          ParamType.Enum,
          false,
        ),
        keluhan: deserializeParam(
          data['keluhan'],
          ParamType.String,
          false,
        ),
        tanggalLahir: deserializeParam(
          data['tanggalLahir'],
          ParamType.DateTime,
          false,
        ),
        sesiSelectedIndex: deserializeParam(
          data['sesiSelectedIndex'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FormDataAnakStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FormDataAnakStruct &&
        nama == other.nama &&
        gender == other.gender &&
        keluhan == other.keluhan &&
        tanggalLahir == other.tanggalLahir &&
        sesiSelectedIndex == other.sesiSelectedIndex;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([nama, gender, keluhan, tanggalLahir, sesiSelectedIndex]);
}

FormDataAnakStruct createFormDataAnakStruct({
  String? nama,
  Gender? gender,
  String? keluhan,
  DateTime? tanggalLahir,
  int? sesiSelectedIndex,
}) =>
    FormDataAnakStruct(
      nama: nama,
      gender: gender,
      keluhan: keluhan,
      tanggalLahir: tanggalLahir,
      sesiSelectedIndex: sesiSelectedIndex,
    );
