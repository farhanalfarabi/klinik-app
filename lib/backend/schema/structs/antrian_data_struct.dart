// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AntrianDataStruct extends BaseStruct {
  AntrianDataStruct({
    int? idAntrian,
    int? idDokter,
    int? idPasien,
    String? idUser,
    int? idSesi,
    DateTime? tanggalDaftar,
    DateTime? tanggalBerobat,
    MetodeBayar? metodeBayar,
    int? noAntrian,
    StatusAntrian? statusAntrian,
    DateTime? waktuTiba,
    DateTime? waktuMasuk,
    DateTime? waktuKeluar,
    PasienDataStruct? pasien,
  })  : _idAntrian = idAntrian,
        _idDokter = idDokter,
        _idPasien = idPasien,
        _idUser = idUser,
        _idSesi = idSesi,
        _tanggalDaftar = tanggalDaftar,
        _tanggalBerobat = tanggalBerobat,
        _metodeBayar = metodeBayar,
        _noAntrian = noAntrian,
        _statusAntrian = statusAntrian,
        _waktuTiba = waktuTiba,
        _waktuMasuk = waktuMasuk,
        _waktuKeluar = waktuKeluar,
        _pasien = pasien;

  // "id_antrian" field.
  int? _idAntrian;
  int get idAntrian => _idAntrian ?? 0;
  set idAntrian(int? val) => _idAntrian = val;

  void incrementIdAntrian(int amount) => idAntrian = idAntrian + amount;

  bool hasIdAntrian() => _idAntrian != null;

  // "id_dokter" field.
  int? _idDokter;
  int get idDokter => _idDokter ?? 0;
  set idDokter(int? val) => _idDokter = val;

  void incrementIdDokter(int amount) => idDokter = idDokter + amount;

  bool hasIdDokter() => _idDokter != null;

  // "id_pasien" field.
  int? _idPasien;
  int get idPasien => _idPasien ?? 0;
  set idPasien(int? val) => _idPasien = val;

  void incrementIdPasien(int amount) => idPasien = idPasien + amount;

  bool hasIdPasien() => _idPasien != null;

  // "id_user" field.
  String? _idUser;
  String get idUser => _idUser ?? '';
  set idUser(String? val) => _idUser = val;

  bool hasIdUser() => _idUser != null;

  // "id_sesi" field.
  int? _idSesi;
  int get idSesi => _idSesi ?? 0;
  set idSesi(int? val) => _idSesi = val;

  void incrementIdSesi(int amount) => idSesi = idSesi + amount;

  bool hasIdSesi() => _idSesi != null;

  // "tanggal_daftar" field.
  DateTime? _tanggalDaftar;
  DateTime? get tanggalDaftar => _tanggalDaftar;
  set tanggalDaftar(DateTime? val) => _tanggalDaftar = val;

  bool hasTanggalDaftar() => _tanggalDaftar != null;

  // "tanggal_berobat" field.
  DateTime? _tanggalBerobat;
  DateTime? get tanggalBerobat => _tanggalBerobat;
  set tanggalBerobat(DateTime? val) => _tanggalBerobat = val;

  bool hasTanggalBerobat() => _tanggalBerobat != null;

  // "metode_bayar" field.
  MetodeBayar? _metodeBayar;
  MetodeBayar? get metodeBayar => _metodeBayar;
  set metodeBayar(MetodeBayar? val) => _metodeBayar = val;

  bool hasMetodeBayar() => _metodeBayar != null;

  // "no_antrian" field.
  int? _noAntrian;
  int get noAntrian => _noAntrian ?? 0;
  set noAntrian(int? val) => _noAntrian = val;

  void incrementNoAntrian(int amount) => noAntrian = noAntrian + amount;

  bool hasNoAntrian() => _noAntrian != null;

  // "status_antrian" field.
  StatusAntrian? _statusAntrian;
  StatusAntrian? get statusAntrian => _statusAntrian;
  set statusAntrian(StatusAntrian? val) => _statusAntrian = val;

  bool hasStatusAntrian() => _statusAntrian != null;

  // "waktu_tiba" field.
  DateTime? _waktuTiba;
  DateTime? get waktuTiba => _waktuTiba;
  set waktuTiba(DateTime? val) => _waktuTiba = val;

  bool hasWaktuTiba() => _waktuTiba != null;

  // "waktu_masuk" field.
  DateTime? _waktuMasuk;
  DateTime? get waktuMasuk => _waktuMasuk;
  set waktuMasuk(DateTime? val) => _waktuMasuk = val;

  bool hasWaktuMasuk() => _waktuMasuk != null;

  // "waktu_keluar" field.
  DateTime? _waktuKeluar;
  DateTime? get waktuKeluar => _waktuKeluar;
  set waktuKeluar(DateTime? val) => _waktuKeluar = val;

  bool hasWaktuKeluar() => _waktuKeluar != null;

  // "pasien" field.
  PasienDataStruct? _pasien;
  PasienDataStruct get pasien => _pasien ?? PasienDataStruct();
  set pasien(PasienDataStruct? val) => _pasien = val;

  void updatePasien(Function(PasienDataStruct) updateFn) {
    updateFn(_pasien ??= PasienDataStruct());
  }

  bool hasPasien() => _pasien != null;

  static AntrianDataStruct fromMap(Map<String, dynamic> data) =>
      AntrianDataStruct(
        idAntrian: castToType<int>(data['id_antrian']),
        idDokter: castToType<int>(data['id_dokter']),
        idPasien: castToType<int>(data['id_pasien']),
        idUser: data['id_user'] as String?,
        idSesi: castToType<int>(data['id_sesi']),
        tanggalDaftar: data['tanggal_daftar'] as DateTime?,
        tanggalBerobat: data['tanggal_berobat'] as DateTime?,
        metodeBayar: data['metode_bayar'] is MetodeBayar
            ? data['metode_bayar']
            : deserializeEnum<MetodeBayar>(data['metode_bayar']),
        noAntrian: castToType<int>(data['no_antrian']),
        statusAntrian: data['status_antrian'] is StatusAntrian
            ? data['status_antrian']
            : deserializeEnum<StatusAntrian>(data['status_antrian']),
        waktuTiba: data['waktu_tiba'] as DateTime?,
        waktuMasuk: data['waktu_masuk'] as DateTime?,
        waktuKeluar: data['waktu_keluar'] as DateTime?,
        pasien: data['pasien'] is PasienDataStruct
            ? data['pasien']
            : PasienDataStruct.maybeFromMap(data['pasien']),
      );

  static AntrianDataStruct? maybeFromMap(dynamic data) => data is Map
      ? AntrianDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id_antrian': _idAntrian,
        'id_dokter': _idDokter,
        'id_pasien': _idPasien,
        'id_user': _idUser,
        'id_sesi': _idSesi,
        'tanggal_daftar': _tanggalDaftar,
        'tanggal_berobat': _tanggalBerobat,
        'metode_bayar': _metodeBayar?.serialize(),
        'no_antrian': _noAntrian,
        'status_antrian': _statusAntrian?.serialize(),
        'waktu_tiba': _waktuTiba,
        'waktu_masuk': _waktuMasuk,
        'waktu_keluar': _waktuKeluar,
        'pasien': _pasien?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id_antrian': serializeParam(
          _idAntrian,
          ParamType.int,
        ),
        'id_dokter': serializeParam(
          _idDokter,
          ParamType.int,
        ),
        'id_pasien': serializeParam(
          _idPasien,
          ParamType.int,
        ),
        'id_user': serializeParam(
          _idUser,
          ParamType.String,
        ),
        'id_sesi': serializeParam(
          _idSesi,
          ParamType.int,
        ),
        'tanggal_daftar': serializeParam(
          _tanggalDaftar,
          ParamType.DateTime,
        ),
        'tanggal_berobat': serializeParam(
          _tanggalBerobat,
          ParamType.DateTime,
        ),
        'metode_bayar': serializeParam(
          _metodeBayar,
          ParamType.Enum,
        ),
        'no_antrian': serializeParam(
          _noAntrian,
          ParamType.int,
        ),
        'status_antrian': serializeParam(
          _statusAntrian,
          ParamType.Enum,
        ),
        'waktu_tiba': serializeParam(
          _waktuTiba,
          ParamType.DateTime,
        ),
        'waktu_masuk': serializeParam(
          _waktuMasuk,
          ParamType.DateTime,
        ),
        'waktu_keluar': serializeParam(
          _waktuKeluar,
          ParamType.DateTime,
        ),
        'pasien': serializeParam(
          _pasien,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static AntrianDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      AntrianDataStruct(
        idAntrian: deserializeParam(
          data['id_antrian'],
          ParamType.int,
          false,
        ),
        idDokter: deserializeParam(
          data['id_dokter'],
          ParamType.int,
          false,
        ),
        idPasien: deserializeParam(
          data['id_pasien'],
          ParamType.int,
          false,
        ),
        idUser: deserializeParam(
          data['id_user'],
          ParamType.String,
          false,
        ),
        idSesi: deserializeParam(
          data['id_sesi'],
          ParamType.int,
          false,
        ),
        tanggalDaftar: deserializeParam(
          data['tanggal_daftar'],
          ParamType.DateTime,
          false,
        ),
        tanggalBerobat: deserializeParam(
          data['tanggal_berobat'],
          ParamType.DateTime,
          false,
        ),
        metodeBayar: deserializeParam<MetodeBayar>(
          data['metode_bayar'],
          ParamType.Enum,
          false,
        ),
        noAntrian: deserializeParam(
          data['no_antrian'],
          ParamType.int,
          false,
        ),
        statusAntrian: deserializeParam<StatusAntrian>(
          data['status_antrian'],
          ParamType.Enum,
          false,
        ),
        waktuTiba: deserializeParam(
          data['waktu_tiba'],
          ParamType.DateTime,
          false,
        ),
        waktuMasuk: deserializeParam(
          data['waktu_masuk'],
          ParamType.DateTime,
          false,
        ),
        waktuKeluar: deserializeParam(
          data['waktu_keluar'],
          ParamType.DateTime,
          false,
        ),
        pasien: deserializeStructParam(
          data['pasien'],
          ParamType.DataStruct,
          false,
          structBuilder: PasienDataStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'AntrianDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AntrianDataStruct &&
        idAntrian == other.idAntrian &&
        idDokter == other.idDokter &&
        idPasien == other.idPasien &&
        idUser == other.idUser &&
        idSesi == other.idSesi &&
        tanggalDaftar == other.tanggalDaftar &&
        tanggalBerobat == other.tanggalBerobat &&
        metodeBayar == other.metodeBayar &&
        noAntrian == other.noAntrian &&
        statusAntrian == other.statusAntrian &&
        waktuTiba == other.waktuTiba &&
        waktuMasuk == other.waktuMasuk &&
        waktuKeluar == other.waktuKeluar &&
        pasien == other.pasien;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idAntrian,
        idDokter,
        idPasien,
        idUser,
        idSesi,
        tanggalDaftar,
        tanggalBerobat,
        metodeBayar,
        noAntrian,
        statusAntrian,
        waktuTiba,
        waktuMasuk,
        waktuKeluar,
        pasien
      ]);
}

AntrianDataStruct createAntrianDataStruct({
  int? idAntrian,
  int? idDokter,
  int? idPasien,
  String? idUser,
  int? idSesi,
  DateTime? tanggalDaftar,
  DateTime? tanggalBerobat,
  MetodeBayar? metodeBayar,
  int? noAntrian,
  StatusAntrian? statusAntrian,
  DateTime? waktuTiba,
  DateTime? waktuMasuk,
  DateTime? waktuKeluar,
  PasienDataStruct? pasien,
}) =>
    AntrianDataStruct(
      idAntrian: idAntrian,
      idDokter: idDokter,
      idPasien: idPasien,
      idUser: idUser,
      idSesi: idSesi,
      tanggalDaftar: tanggalDaftar,
      tanggalBerobat: tanggalBerobat,
      metodeBayar: metodeBayar,
      noAntrian: noAntrian,
      statusAntrian: statusAntrian,
      waktuTiba: waktuTiba,
      waktuMasuk: waktuMasuk,
      waktuKeluar: waktuKeluar,
      pasien: pasien ?? PasienDataStruct(),
    );
