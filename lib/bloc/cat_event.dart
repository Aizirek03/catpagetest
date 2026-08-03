part of 'cat_bloc.dart';

sealed class CatEvent {
  const CatEvent();
}
@override
List<Object?> get props => [];


class GetCatEvent extends CatEvent {}