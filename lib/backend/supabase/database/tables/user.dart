import '../database.dart';

class UserTable extends SupabaseTable<UserRow> {
  @override
  String get tableName => 'user';

  @override
  UserRow createRow(Map<String, dynamic> data) => UserRow(data);
}

class UserRow extends SupabaseDataRow {
  UserRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserTable();

  String get nama => getField<String>('nama')!;
  set nama(String value) => setField<String>('nama', value);

  int? get hp => getField<int>('hp');
  set hp(int? value) => setField<int>('hp', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get gender => getField<String>('gender');
  set gender(String? value) => setField<String>('gender', value);

  DateTime? get tanggalLahir => getField<DateTime>('tanggal_lahir');
  set tanggalLahir(DateTime? value) =>
      setField<DateTime>('tanggal_lahir', value);

  String? get kota => getField<String>('kota');
  set kota(String? value) => setField<String>('kota', value);

  bool? get statusRegis => getField<bool>('status_regis');
  set statusRegis(bool? value) => setField<bool>('status_regis', value);

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);
}
