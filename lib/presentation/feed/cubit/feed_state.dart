part of 'feed_cubit.dart';

sealed class FeedState with EquatableMixin {
  const FeedState();

  @override
  List<Object?> get props => [];
}

class FeedInitial extends FeedState {
  const FeedInitial();
}

class FeedInProgress extends FeedState {
  const FeedInProgress();
}

class FeedSuccess extends FeedState {
  const FeedSuccess();
}

class FeedFailure extends FeedState {
  const FeedFailure();
}
