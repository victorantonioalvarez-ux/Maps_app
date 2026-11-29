import 'package:flutter/material.dart';

class UIProvider extends ChangeNotifier{
  int _selectedMenuOpt = 1;

  int get selectMenuOpt {
    return this._selectedMenuOpt;
  }

  set selectMenuOpt(int index) {
    this._selectedMenuOpt = index;
    notifyListeners();
  }
}