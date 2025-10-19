import '../database.dart';

class PasienTable extends SupabaseTable<PasienRow> {
  @override
  String get tableName => 'pasien';

  @override
  PasienRow createRow(Map<String, dynamic> data) => PasienRow(data);
}

class PasienRow extends SupabaseDataRow {
  PasienRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PasienTable();

  int get idPasien => getField<int>('id_pasien')!;
  set idPasien(int value) => setField<int>('id_pasien', value);

  String? get namaPasien => getField<String>('nama_pasien');
  set namaPasien(String? value) => setField<String>('nama_pasien', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  DateTime? get tanggalLahir => getField<DateTime>('tanggal_lahir');
  set tanggalLahir(DateTime? value) =>
      setField<DateTime>('tanggal_lahir', value);

  String? get jenisPasien => getField<String>('jenis_pasien');
  set jenisPasien(String? value) => setField<String>('jenis_pasien', value);

  String? get idUser => getField<String>('id_user');
  set idUser(String? value) => setField<String>('id_user', value);

  String? get keluhan => getField<String>('keluhan');
  set keluhan(String? value) => setField<String>('keluhan', value);
}
