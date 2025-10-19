import '../database.dart';

class WhatsappOtpTable extends SupabaseTable<WhatsappOtpRow> {
  @override
  String get tableName => 'whatsapp_otp';

  @override
  WhatsappOtpRow createRow(Map<String, dynamic> data) => WhatsappOtpRow(data);
}

class WhatsappOtpRow extends SupabaseDataRow {
  WhatsappOtpRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappOtpTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  int get otpCode => getField<int>('otp_code')!;
  set otpCode(int value) => setField<int>('otp_code', value);

  bool? get isUsed => getField<bool>('is_used');
  set isUsed(bool? value) => setField<bool>('is_used', value);

  DateTime? get expiredAt => getField<DateTime>('expired_at');
  set expiredAt(DateTime? value) => setField<DateTime>('expired_at', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get idUser => getField<String>('id_user');
  set idUser(String? value) => setField<String>('id_user', value);
}
