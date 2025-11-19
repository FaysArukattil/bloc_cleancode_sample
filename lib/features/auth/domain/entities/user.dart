import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String? refresh;
  final String? access;
  final int? id;
  final String? name;
  final String? place;
  final String? email;

  const User({
    this.refresh,
    this.access,
    this.id,
    this.name,
    this.place,
    this.email,
  });

  @override
  List<Object?> get props => [refresh, access, id, name, place, email];
}
