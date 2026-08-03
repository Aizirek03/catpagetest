part of 'cat_bloc.dart';

sealed class CatState {
  const CatState();
}

final class CatInitial extends CatState {
}

class CatLoading extends CatState{}
class CatLoaded extends CatState {
  final CatModel cat;

  CatLoaded(this.cat);
}

class CatError extends CatState {

}