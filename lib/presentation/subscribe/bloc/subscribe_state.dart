part of 'subscribe_bloc.dart';

sealed class FetchRssStatus with EquatableMixin {
  const FetchRssStatus();

  @override
  List<Object?> get props => [];
}

class FetchRssInitial extends FetchRssStatus {
  const FetchRssInitial();
}

class FetchRssInProgress extends FetchRssStatus {
  const FetchRssInProgress();
}

class FetchRssSuccess extends FetchRssStatus {
  const FetchRssSuccess();
}

class FetchRssFailure extends FetchRssStatus {
  const FetchRssFailure();
}

class SubscribeState with EquatableMixin {
  const SubscribeState({
    this.rssUrl = '',
    this.status = const FetchRssInitial(),
  });

  final String rssUrl;
  final FetchRssStatus status;

  SubscribeState copyWith({String? rssUrl, FetchRssStatus? status}) {
    return SubscribeState(
      rssUrl: rssUrl ?? this.rssUrl,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [rssUrl, status];
}
