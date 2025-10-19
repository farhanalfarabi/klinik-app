import '../database.dart';

class OperasionalTable extends SupabaseTable<OperasionalRow> {
  @override
  String get tableName => 'operasional';

  @override
  OperasionalRow createRow(Map<String, dynamic> data) => OperasionalRow(data);
}

class OperasionalRow extends SupabaseDataRow {
  OperasionalRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OperasionalTable();

  int get idOps => getField<int>('id_ops')!;
  set idOps(int value) => setField<int>('id_ops', value);

  int? get idDokter => getField<int>('id_dokter');
  set idDokter(int? value) => setField<int>('id_dokter', value);

  String? get hari => getField<String>('hari');
  set hari(String? value) => setField<String>('hari', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  int? get sesi => getField<int>('sesi');
  set sesi(int? value) => setField<int>('sesi', value);

  PostgresTime? get jamMulai => getField<PostgresTime>('jam_mulai');
  set jamMulai(PostgresTime? value) =>
      setField<PostgresTime>('jam_mulai', value);

  PostgresTime? get jamSelesai => getField<PostgresTime>('jam_selesai');
  set jamSelesai(PostgresTime? value) =>
      setField<PostgresTime>('jam_selesai', value);

  int? get kuotaAntrian => getField<int>('kuota_antrian');
  set kuotaAntrian(int? value) => setField<int>('kuota_antrian', value);

  String? get statusKuota => getField<String>('status_kuota');
  set statusKuota(String? value) => setField<String>('status_kuota', value);

  String? get kodeOperasional => getField<String>('kode_operasional');
  set kodeOperasional(String? value) =>
      setField<String>('kode_operasional', value);

  int get defaultKuotaAntrian => getField<int>('default_kuota_antrian')!;
  set defaultKuotaAntrian(int value) =>
      setField<int>('default_kuota_antrian', value);
}
