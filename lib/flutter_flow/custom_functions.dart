import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

int formatIndonesiaWhatsappNumber(String whatsappNumber) {
  if (whatsappNumber.startsWith("0")) {
    whatsappNumber = "62" + whatsappNumber.substring(1);
  } else if (whatsappNumber.startsWith("8")) {
    whatsappNumber = "62" + whatsappNumber;
  }

  return int.parse(whatsappNumber);
}

List<String> intRangeCustom(
  String start,
  String end,
  String step,
) {
  int iEnd = int.parse(end);

  int iStart = int.parse(start);
  int iStep = int.parse(step);
  if (iStart <= iEnd) {
    return [for (var i = iStart; i <= iEnd; i += iStep) i.toString()];
  } else {
    return [for (var i = iStart; i >= iEnd; i -= iStep) i.toString()];
  }
}

String coutingDay(DateTime dateTime) {
  int year = dateTime.year;
  int month = dateTime.month;
  return DateTime(year, month + 1, 0)
      .day
      .toString(); // Menghitung jumlah hari di bulan
}

DateTime? changeSpecificDateFromDateTime(
  DateTime dateTime,
  String newValue,
  DateType type,
) {
  final int iValue = int.tryParse(newValue) ?? -1;

  switch (type) {
    case DateType.Day:
      final int maxDay = DateTime(dateTime.year, dateTime.month + 1, 0).day;
      if (iValue < 1 || iValue > maxDay) return null;

      return DateTime(dateTime.year, dateTime.month, iValue);

    case DateType.Month:
      if (iValue < 1 || iValue > 12) return null;

      final int maxNewDay = DateTime(dateTime.year, iValue + 1, 0).day;
      final int safeDay = dateTime.day <= maxNewDay ? dateTime.day : maxNewDay;

      return DateTime(dateTime.year, iValue, safeDay);

    case DateType.Year:
      if (iValue < 1 || iValue > 9999) return null;

      final int maxNewDay = DateTime(iValue, dateTime.month + 1, 0).day;
      final int safeDay = dateTime.day <= maxNewDay ? dateTime.day : maxNewDay;

      return DateTime(iValue, dateTime.month, safeDay);
  }
}

String formatWhatsappForEmail(String whatsappNumber) {
  return "${formatIndonesiaWhatsappNumber(whatsappNumber)}@adminantriku.com";
}

String hitungUmur(DateTime dateTimeLahir) {
  DateTime now = DateTime.now();

  int ageInYears = now.year - dateTimeLahir.year;

  if (now.month < dateTimeLahir.month ||
      (now.month == dateTimeLahir.month && now.day < dateTimeLahir.day)) {
    ageInYears--;
  }

  if (ageInYears == 0) {
    int ageInMonths = now.month - dateTimeLahir.month;

    if (now.day < dateTimeLahir.day) {
      ageInMonths--;
    }

    if (ageInMonths < 0) {
      ageInMonths = 0;
    }

    return "$ageInMonths Bulan";
  }

  return "$ageInYears Tahun";
}

DateTime dateTimeAtMidNight(DateTime n) {
  return DateTime(n.year, n.month, n.day);
}

String cekSesiSekarang(DokterDataStruct dataDokter) {
  final operasionalList = dataDokter.operasional;

  if (operasionalList.isEmpty) {
    return "Tidak ada jam operasional";
  }

  final now = DateTime.now();
  final currentTime = Duration(
    hours: now.hour,
    minutes: now.minute,
    seconds: now.second,
  );

  for (final operasional in operasionalList) {
    final jamMulai = operasional.jamMulai;
    final jamSelesai = operasional.jamSelesai;

    if (jamMulai == null || jamSelesai == null) {
      continue;
    }

    final startTime = Duration(
      hours: jamMulai.hour,
      minutes: jamMulai.minute,
      seconds: jamMulai.second,
    );

    final endTime = Duration(
      hours: jamSelesai.hour,
      minutes: jamSelesai.minute,
      seconds: jamSelesai.second,
    );

    final isInSession = startTime <= endTime
        ? currentTime >= startTime &&
            currentTime <= endTime // Kasus normal (09:00 - 17:00)
        : currentTime >= startTime ||
            currentTime <=
                endTime; // Kasus melewati tengah malam (22:00 - 02:00)

    if (isInSession) {
      return "Sesi ${operasional.sesi} Sisa Kuota ${operasional.kuotaAntrian}";
    }
  }

  return "Tidak ada sesi pada jam saat ini";
}

List<AntrianDataStruct> filterAntrian(
  List<AntrianDataStruct> antrianData,
  FilterAntrianStruct filterAntrianData,
) {
  //filter ini menggunakan logika "OR"

  List<AntrianDataStruct> result = [];

  if (filterAntrianData.statusAntrian.isNotEmpty) {
    for (final i in filterAntrianData.statusAntrian) {
      result.addAll(
          antrianData.where((data) => data.statusAntrian!.name == i.name));
    }
  }

  //ini ambigu
  if (filterAntrianData.metodePembayaran.isNotEmpty) {
    for (final i in filterAntrianData.metodePembayaran) {
      result.addAll(
          antrianData.where((data) => data.metodeBayar!.name == i.name));
    }
  }

  return result;
}

String countingDays(DateTime dateTime) {
  int year = dateTime.year;
  int month = dateTime.month;
  return DateTime(year, month + 1, 0)
      .day
      .toString(); // Menghitung jumlah hari di bulan
}

List<String> generateOperationalDropdownRange(
  DateType dropDownType,
  DateTime tanggalOperasional,
) {
  final now = DateTime.now();

  switch (dropDownType) {
    case DateType.Day:
      return [];
    case DateType.Month:
      final startMonth =
          (tanggalOperasional.year == now.year) ? tanggalOperasional.month : 1;

      const endMonth = 12;

      return intRangeCustom(startMonth.toString(), endMonth.toString(), "1");

    case DateType.Year:
      final startYear = tanggalOperasional.year;
      final endYear = now.year + 2;

      return intRangeCustom(startYear.toString(), endYear.toString(), "1");
  }
}

HariOperasional cekHariSekarang(DateTime date) {
  Map<int, String> namaHari = {
    1: 'Senin',
    2: 'Selasa',
    3: 'Rabu',
    4: 'Kamis',
    5: 'Jumaat',
    6: 'Sabtu',
    7: 'Minggu'
  };

  String hariSekarang = namaHari[date.weekday] ?? '';

  return HariOperasional.values.firstWhere(
      (hari) => hariSekarang.toLowerCase() == hari.name.toLowerCase());
}
