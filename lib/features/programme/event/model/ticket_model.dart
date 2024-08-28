import 'dart:convert';
import 'event_model.dart';

class TicketModel {
  final String id;
  final String section;
  final String seat;
  final double cost;
  final EventModel event;

  TicketModel({
    required this.id,
    required this.section,
    required this.seat,
    required this.cost,
    required this.event,
  });

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      id: json['id'],
      section: json['section'],
      seat: json['seat'],
      cost: json['cost'].toDouble(),
      event: EventModel.fromJson(json['event']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'section': section,
      'seat': seat,
      'cost': cost,
      'event': event.toJson(),
    };
  }

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
