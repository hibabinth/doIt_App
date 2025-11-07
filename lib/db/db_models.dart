import 'package:hive/hive.dart';

part 'db_models.g.dart'; // Generated file

@HiveType(typeId: 1)
class UserModel extends HiveObject {
  @HiveField(0)
  String userId;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String password;

  UserModel({
    required this.userId,
    required this.name,
    required this.email,
    required this.password,
  });
}

@HiveType(typeId: 2)
class TaskModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String? description;

  @HiveField(2)
  bool isFavorite;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  String userId;

  @HiveField(5)
  DateTime? scheduledDate;
  @HiveField(6)
  DateTime? createdAt;

  TaskModel({
    required this.title,
    required this.description,
    this.isFavorite = false,
    this.isCompleted = false,
    required this.userId,
    this.scheduledDate,
  }) : createdAt = DateTime.now();
}

@HiveType(typeId: 3)
class ListModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String? description;

  @HiveField(2)
  bool isFavorite;

  @HiveField(3)
  String userId;

  @HiveField(4)
  DateTime? createdAt;

  @HiveField(5)
  List<ListItemModel> items;

  ListModel({
    required this.title,
    this.description,
    this.isFavorite = false,
    required this.userId,
    List<ListItemModel>? items,
  }) : items = items ?? [],
       createdAt = DateTime.now();
}

@HiveType(typeId: 4)
class ListItemModel extends HiveObject {
  @HiveField(0)
  String content;

  @HiveField(1)
  bool isCompleted;

  @HiveField(2)
  DateTime? createdAt;

  ListItemModel({required this.content, this.isCompleted = false})
    : createdAt = DateTime.now();
}

@HiveType(typeId: 5)
class EventModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String? description;

  @HiveField(2)
  DateTime eventDate;

  @HiveField(3)
  DateTime eventStartTime;

  @HiveField(4)
  DateTime eventEndTime;

  @HiveField(5)
  String? location;

  @HiveField(6)
  bool isFavorite;

  @HiveField(7)
  String userId;

  @HiveField(8)
  DateTime? createdAt;

  @HiveField(9)
  String? category;

  @HiveField(10)
  String? color;

  EventModel({
    required this.title,
    this.description,
    required this.eventDate,
    required this.eventStartTime,
    required this.eventEndTime,
    this.location,
    this.isFavorite = false,
    required this.userId,
    this.category,
    this.color,
  }) : createdAt = DateTime.now();
}

@HiveType(typeId: 6)
class NoteModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String content;

  @HiveField(2)
  bool isFavorite;

  @HiveField(3)
  String userId;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  DateTime? updatedAt;

  @HiveField(6)
  List<String> tags;
  @HiveField(7)
  int colorIndex;

  @HiveField(8)
  double fontSize;

  @HiveField(9)
  bool isDarkMode;

  NoteModel({
    required this.title,
    required this.content,
    this.isFavorite = false,
    required this.userId,
    required this.createdAt,
    this.updatedAt,
    List<String>? tags,
    this.colorIndex = 0,
    this.fontSize = 16.0,
    this.isDarkMode = false,
  }) : tags = tags ?? [];
}
