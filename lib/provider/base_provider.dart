// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:ludo_assignment/locator.dart';
import 'package:ludo_assignment/services/api_service.dart';


enum ViewState { Idle, Busy }

class BaseProvider extends ChangeNotifier {
  ViewState _state = ViewState.Idle;
  Api api = locator<Api>();
  ViewState get state => _state;
  bool _isDisposed = false;

  void setState(ViewState viewState) {
    _state = viewState;
    customNotify();
  }

  void customNotify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  bool isLoading = false;

  void updateIsLoading(bool val) {
    isLoading = val;
    customNotify();
  }
}
