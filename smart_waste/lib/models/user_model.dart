import 'package:flutter/material.dart';

enum UserRole { fieldManager, binOwner, admin }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? phone;
  final String? department;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phone,
    this.department,
  });

  User copyWith({
    String? id,
    String? name,
    String? email,
    UserRole? role,
    String? phone,
    String? department,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      department: department ?? this.department,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.toString(),
      'phone': phone,
      'department': department,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: UserRole.values.firstWhere(
        (e) => e.toString() == json['role'],
        orElse: () => UserRole.fieldManager,
      ),
      phone: json['phone'],
      department: json['department'],
    );
  }
}

enum BinStatus { empty, halfFull, full, offline }

class Bin {
  final String id;
  final String location;
  final double latitude;
  final double longitude;
  final double fillLevel; // 0.0 to 1.0
  final double weight; // in kg
  final BinStatus status;
  final DateTime lastUpdated;

  Bin({
    required this.id,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.fillLevel,
    required this.weight,
    required this.status,
    required this.lastUpdated,
  });

  Color get statusColor {
    switch (status) {
      case BinStatus.empty:
        return Color(0xFF4CAF50); // Green
      case BinStatus.halfFull:
        return Color(0xFFFF9800); // Orange
      case BinStatus.full:
        return Color(0xFFD32F2F); // Red
      case BinStatus.offline:
        return Color(0xFF616161); // Grey
    }
  }

  String get statusText {
    switch (status) {
      case BinStatus.empty:
        return 'Empty';
      case BinStatus.halfFull:
        return 'Half Full';
      case BinStatus.full:
        return 'Full';
      case BinStatus.offline:
        return 'Offline';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'fillLevel': fillLevel,
      'weight': weight,
      'status': status.toString(),
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory Bin.fromJson(Map<String, dynamic> json) {
    return Bin(
      id: json['id'],
      location: json['location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      fillLevel: json['fillLevel'],
      weight: json['weight'],
      status: BinStatus.values.firstWhere(
        (e) => e.toString() == json['status'],
        orElse: () => BinStatus.empty,
      ),
      lastUpdated: DateTime.parse(json['lastUpdated']),
    );
  }
}

class IncidentReport {
  final String id;
  final String title;
  final String description;
  final String location;
  final String category;
  final String priority;
  final String reportedBy;
  final DateTime reportedAt;
  final String status;

  IncidentReport({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.category,
    required this.priority,
    required this.reportedBy,
    required this.reportedAt,
    this.status = 'Open',
  });

  Color get priorityColor {
    switch (priority.toLowerCase()) {
      case 'low':
        return Color(0xFF4CAF50);
      case 'medium':
        return Color(0xFFFF9800);
      case 'high':
        return Color(0xFFD32F2F);
      case 'critical':
        return Color(0xFF9C27B0);
      default:
        return Color(0xFF616161);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'location': location,
      'category': category,
      'priority': priority,
      'reportedBy': reportedBy,
      'reportedAt': reportedAt.toIso8601String(),
      'status': status,
    };
  }

  factory IncidentReport.fromJson(Map<String, dynamic> json) {
    return IncidentReport(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      category: json['category'],
      priority: json['priority'],
      reportedBy: json['reportedBy'],
      reportedAt: DateTime.parse(json['reportedAt']),
      status: json['status'] ?? 'Open',
    );
  }
}

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final String type;
  final DateTime timestamp;
  final bool isRead;
  final Map<String, dynamic>? data;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.timestamp,
    this.isRead = false,
    this.data,
  });

  Color get typeColor {
    switch (type.toLowerCase()) {
      case 'alert':
        return Color(0xFFD32F2F);
      case 'warning':
        return Color(0xFFFF9800);
      case 'info':
        return Color(0xFF2196F3);
      case 'success':
        return Color(0xFF4CAF50);
      default:
        return Color(0xFF616161);
    }
  }

  IconData get typeIcon {
    switch (type.toLowerCase()) {
      case 'alert':
        return Icons.error_rounded;
      case 'warning':
        return Icons.warning_rounded;
      case 'info':
        return Icons.info_rounded;
      case 'success':
        return Icons.check_circle_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'type': type,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'data': data,
    };
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'],
      message: json['message'],
      type: json['type'],
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['isRead'] ?? false,
      data: json['data'],
    );
  }
}
