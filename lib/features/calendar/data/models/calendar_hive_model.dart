import 'package:hive/hive.dart';
import '../../domain/entities/calendar_entity.dart';

part 'calendar_hive_model.g.dart';

@HiveType(typeId: 4)
class CalendarHiveModel extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String startDate;

  @HiveField(2)
  final String endDate;

  CalendarHiveModel({
    required this.name,
    required this.startDate,
    required this.endDate,
  });

  factory CalendarHiveModel.fromEntity(CalendarEntity entity) {
    return CalendarHiveModel(
      name: entity.name,
      startDate: entity.startDate,
      endDate: entity.endDate,
    );
  }

  CalendarEntity toEntity() {
    return CalendarEntity(
      name: name,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
