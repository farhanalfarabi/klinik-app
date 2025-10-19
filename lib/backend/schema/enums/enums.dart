import 'package:collection/collection.dart';

enum Gender {
  Laki_Laki,
  Perempuan,
}

enum DateType {
  Day,
  Month,
  Year,
}

enum OtpRequestType {
  Login,
  EditProfile,
}

enum DokterSpesialis {
  Kandungan,
  Anak,
}

enum DokterStatusHarian {
  Ada,
  Belum_Ada,
  Libur,
  Cuti,
}

enum HariOperasional {
  Minggu,
  Senin,
  Selasa,
  Rabu,
  Kamis,
  Jumaat,
  Sabtu,
}

enum StatusOperasional {
  Kerja,
  Libur,
}

enum StatusKuotaOperasional {
  Penuh,
  Tersedia,
}

enum MetodeBayar {
  Pending,
  Qris,
  Invoice,
  Free,
  Free_Admin,
}

enum StatusAntrian {
  Pending,
  Terlewat,
  Otw,
  Di_Tempat,
  Masuk,
  Selesai,
  Batal,
}

enum FormType {
  Create,
  Edit,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Gender):
      return Gender.values.deserialize(value) as T?;
    case (DateType):
      return DateType.values.deserialize(value) as T?;
    case (OtpRequestType):
      return OtpRequestType.values.deserialize(value) as T?;
    case (DokterSpesialis):
      return DokterSpesialis.values.deserialize(value) as T?;
    case (DokterStatusHarian):
      return DokterStatusHarian.values.deserialize(value) as T?;
    case (HariOperasional):
      return HariOperasional.values.deserialize(value) as T?;
    case (StatusOperasional):
      return StatusOperasional.values.deserialize(value) as T?;
    case (StatusKuotaOperasional):
      return StatusKuotaOperasional.values.deserialize(value) as T?;
    case (MetodeBayar):
      return MetodeBayar.values.deserialize(value) as T?;
    case (StatusAntrian):
      return StatusAntrian.values.deserialize(value) as T?;
    case (FormType):
      return FormType.values.deserialize(value) as T?;
    default:
      return null;
  }
}
