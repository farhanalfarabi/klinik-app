// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FormDataKandunganStruct extends BaseStruct {
  FormDataKandunganStruct({
    String? nama,
    int? umurKandungan,
    int? anakKe,
    DateTime? tanggalLahir,
    String? keluhan,
    int? sesiSelectedIndex,
  })  : _nama = nama,
        _umurKandungan = umurKandungan,
        _anakKe = anakKe,
        _tanggalLahir = tanggalLahir,
        _keluhan = keluhan,
        _sesiSelectedIndex = sesiSelectedIndex;

  // "nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  set nama(String? val) => _nama = val;

  bool hasNama() => _nama != null;

  // "umurKandungan" field.
  int? _umurKandungan;
  int get umurKandungan => _umurKandungan ?? 0;
  set umurKandungan(int? val) => _umurKandungan = val;

  void incrementUmurKandungan(int amount) =>
      umurKandungan = umurKandungan + amount;

  bool hasUmurKandungan() => _umurKandungan != null;

  // "anakKe" field.
  int? _anakKe;
  int get anakKe => _anakKe ?? 0;
  set anakKe(int? val) => _anakKe = val;

  void incrementAnakKe(int amount) => anakKe = anakKe + amount;

  bool hasAnakKe() => _anakKe != null;

  // "tanggalLahir" field.
  DateTime? _tanggalLahir;
  DateTime? get tanggalLahir => _tanggalLahir;
  set tanggalLahir(DateTime? val) => _tanggalLahir = val;

  bool hasTanggalLahir() => _tanggalLahir != null;

  // "keluhan" field.
  String? _keluhan;
  String get keluhan => _keluhan ?? '';
  set keluhan(String? val) => _keluhan = val;

  bool hasKeluhan() => _keluhan != null;

  // "sesiSelectedIndex" field.
  int? _sesiSelectedIndex;
  int get sesiSelectedIndex => _sesiSelectedIndex ?? -1;
  set sesiSelectedIndex(int? val) => _sesiSelectedIndex = val;

  void incrementSesiSelectedIndex(int amount) =>
      sesiSelectedIndex = sesiSelectedIndex + amount;

  bool hasSesiSelectedIndex() => _sesiSelectedIndex != null;

  static FormDataKandunganStruct fromMap(Map<String, dynamic> data) =>
      FormDataKandunganStruct(
        nama: data['nama'] as String?,
        umurKandungan: castToType<int>(data['umurKandungan']),
        anakKe: castToType<int>(data['anakKe']),
        tanggalLahir: data['tanggalLahir'] as DateTime?,
        keluhan: data['keluhan'] as String?,
        sesiSelectedIndex: castToType<int>(data['sesiSelectedIndex']),
      );

  static FormDataKandunganStruct? maybeFromMap(dynamic data) => data is Map
      ? FormDataKandunganStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nama': _nama,
        'umurKandungan': _umurKandungan,
        'anakKe': _anakKe,
        'tanggalLahir': _tanggalLahir,
        'keluhan': _keluhan,
        'sesiSelectedIndex': _sesiSelectedIndex,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nama': serializeParam(
          _nama,
          ParamType.String,
        ),
        'umurKandungan': serializeParam(
          _umurKandungan,
          ParamType.int,
        ),
        'anakKe': serializeParam(
          _anakKe,
          ParamType.int,
        ),
        'tanggalLahir': serializeParam(
          _tanggalLahir,
          ParamType.DateTime,
        ),
        'keluhan': serializeParam(
          _keluhan,
          ParamType.String,
        ),
        'sesiSelectedIndex': serializeParam(
          _sesiSelectedIndex,
          ParamType.int,
        ),
      }.withoutNulls;

  static FormDataKandunganStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      FormDataKandunganStruct(
        nama: deserializeParam(
          data['nama'],
          ParamType.String,
          false,
        ),
        umurKandungan: deserializeParam(
          data['umurKandungan'],
          ParamType.int,
          false,
        ),
        anakKe: deserializeParam(
          data['anakKe'],
          ParamType.int,
          false,
        ),
        tanggalLahir: deserializeParam(
          data['tanggalLahir'],
          ParamType.DateTime,
          false,
        ),
        keluhan: deserializeParam(
          data['keluhan'],
          ParamType.String,
          false,
        ),
        sesiSelectedIndex: deserializeParam(
          data['sesiSelectedIndex'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'FormDataKandunganStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FormDataKandunganStruct &&
        nama == other.nama &&
        umurKandungan == other.umurKandungan &&
        anakKe == other.anakKe &&
        tanggalLahir == other.tanggalLahir &&
        keluhan == other.keluhan &&
        sesiSelectedIndex == other.sesiSelectedIndex;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [nama, umurKandungan, anakKe, tanggalLahir, keluhan, sesiSelectedIndex]);
}

FormDataKandunganStruct createFormDataKandunganStruct({
  String? nama,
  int? umurKandungan,
  int? anakKe,
  DateTime? tanggalLahir,
  String? keluhan,
  int? sesiSelectedIndex,
}) =>
    FormDataKandunganStruct(
      nama: nama,
      umurKandungan: umurKandungan,
      anakKe: anakKe,
      tanggalLahir: tanggalLahir,
      keluhan: keluhan,
      sesiSelectedIndex: sesiSelectedIndex,
    );
