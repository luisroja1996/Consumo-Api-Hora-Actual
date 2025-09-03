class TimeModel {
  final int? year;
  final int? month;
  final int? day;
  final int? hour;
  final int? minute;
  final int? seconds;
  final int? milliseconds;
  final String? dateTime;
  final String? date;
  final String? time;
  final String? timeZone;
  final String? dayOfWeek;
  final bool? dstActive;

  TimeModel({
    this.year,
    this.month,
    this.day,
    this.hour,
    this.minute,
    this.seconds,
    this.milliseconds,
    this.dateTime,
    this.date,
    this.time,
    this.timeZone,
    this.dayOfWeek,
    this.dstActive,
  });

  factory TimeModel.fromJson(Map<String, dynamic> json) {
    return TimeModel(
      year: json['year'] as int?,
      month: json['month'] as int?,
      day: json['day'] as int?,
      hour: json['hour'] as int?,
      minute: json['minute'] as int?,
      seconds: json['seconds'] as int?,
      milliseconds: json['milliseconds'] as int?,
      dateTime: json['dateTime'] as String?,
      date: json['date'] as String?,
      time: json['time'] as String?,
      timeZone: json['timeZone'] as String?,
      dayOfWeek: json['dayOfWeek'] as String?,
      dstActive: json['dstActive'] as bool?,
    );
  }
}