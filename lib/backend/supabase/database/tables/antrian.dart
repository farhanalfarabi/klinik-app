import '../database.dart';

class AntrianTable extends SupabaseTable<AntrianRow> {
  @override
  String get tableName => 'antrian';

  @override
  AntrianRow createRow(Map<String, dynamic> data) => AntrianRow(data);
}

class AntrianRow extends SupabaseDataRow {
  AntrianRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AntrianTable();

  int get idAntrian => getField<int>('id_antrian')!;
  set idAntrian(int value) => setField<int>('id_antrian', value);

  int? get idDokter => getField<int>('id_dokter');
  set idDokter(int? value) => setField<int>('id_dokter', value);

  int? get idPasien => getField<int>('id_pasien');
  set idPasien(int? value) => setField<int>('id_pasien', value);

  int? get idSesi => getField<int>('id_sesi');
  set idSesi(int? value) => setField<int>('id_sesi', value);

  DateTime? get tanggalDaftar => getField<DateTime>('tanggal_daftar');
  set tanggalDaftar(DateTime? value) =>
      setField<DateTime>('tanggal_daftar', value);

  DateTime? get tanggalBerobat => getField<DateTime>('tanggal_berobat');
  set tanggalBerobat(DateTime? value) =>
      setField<DateTime>('tanggal_berobat', value);

  String? get metodeBayar => getField<String>('metode_bayar');
  set metodeBayar(String? value) => setField<String>('metode_bayar', value);

  int? get noAntrian => getField<int>('no_antrian');
  set noAntrian(int? value) => setField<int>('no_antrian', value);

  String? get statusAntrian => getField<String>('status_antrian');
  set statusAntrian(String? value) => setField<String>('status_antrian', value);

  PostgresTime? get waktuTiba => getField<PostgresTime>('waktu_tiba');
  set waktuTiba(PostgresTime? value) =>
      setField<PostgresTime>('waktu_tiba', value);

  PostgresTime? get waktuMasuk => getField<PostgresTime>('waktu_masuk');
  set waktuMasuk(PostgresTime? value) =>
      setField<PostgresTime>('waktu_masuk', value);

  PostgresTime? get waktuKeluar => getField<PostgresTime>('waktu_keluar');
  set waktuKeluar(PostgresTime? value) =>
      setField<PostgresTime>('waktu_keluar', value);

  String get idUser => getField<String>('id_user')!;
  set idUser(String value) => setField<String>('id_user', value);
}
