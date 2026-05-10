part of 'subscribe_bloc.dart';

sealed class SubscribeEvent with EquatableMixin {
  const SubscribeEvent();

  @override
  List<Object?> get props => [];
}

class SubscribeUrlChanged extends SubscribeEvent {
  const SubscribeUrlChanged(this.url);

  final String url;

  @override
  List<Object?> get props => [url];
}
