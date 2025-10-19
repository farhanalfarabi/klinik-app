import '../database.dart';

class DokterTable extends SupabaseTable<DokterRow> {
  @override
  String get tableName => 'dokter';

  @override
  DokterRow createRow(Map<String, dynamic> data) => DokterRow(data);
}

class DokterRow extends SupabaseDataRow {
  DokterRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DokterTable();

  int get idDokter => getField<int>('id_dokter')!;
  set idDokter(int value) => setField<int>('id_dokter', value);

  String? get nama => getField<String>('nama');
  set nama(String? value) => setField<String>('nama', value);

  int? get hp => getField<int>('hp');
  set hp(int? value) => setField<int>('hp', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  String? get spesialis => getField<String>('spesialis');
  set spesialis(String? value) => setField<String>('spesialis', value);

  String? get kota => getField<String>('kota');
  set kota(String? value) => setField<String>('kota', value);

  String? get alamat => getField<String>('alamat');
  set alamat(String? value) => setField<String>('alamat', value);

  String? get statusHarian => getField<String>('status_harian');
  set statusHarian(String? value) => setField<String>('status_harian', value);

  String? get kodeDokter => getField<String>('kode_dokter');
  set kodeDokter(String? value) => setField<String>('kode_dokter', value);

  String? get uuid => getField<String>('uuid');
  set uuid(String? value) => setField<String>('uuid', value);

  String? get alasanKetidakhadiran => getField<String>('alasan_ketidakhadiran');
  set alasanKetidakhadiran(String? value) =>
      setField<String>('alasan_ketidakhadiran', value);
}
