import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class DisposingBloc<Event, State> extends Bloc<Event, State> {
  DisposingBloc(super.initialState, {
    List<ChangeNotifier>? disposables,
    List<StreamSink>? streams,
    List<StreamSubscription>? subscriptions,
  }) {
    if (disposables != null) {
      _disposables.addAll(disposables,);
    }
    if (streams != null) {
      _streams.addAll(streams,);
    }
    if (subscriptions != null) {
      _subscriptions.addAll(subscriptions,);
    }
  }

  final List<ChangeNotifier> _disposables = [];
  final List<StreamSink> _streams = [];
  final List<StreamSubscription> _subscriptions = [];

  void addSubscription (StreamSubscription subscription,) {
    _subscriptions.add(subscription,);
  }

  @override
  Future<void> close() {
    for (var disposable in _disposables) {
      disposable.dispose();
    }
    for (var stream in _streams) {
      stream.close();
    }
    for (var sub in _subscriptions) {
      sub.cancel();
    }
    return super.close();
  }
}