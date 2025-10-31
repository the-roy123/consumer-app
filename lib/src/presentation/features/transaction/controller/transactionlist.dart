import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';

import 'package:dailymoo/src/core/app_constants.dart';
import 'package:dailymoo/src/infrastructure/models/apierror.dart';
import 'package:dailymoo/src/infrastructure/models/recent_transactions.dart';
import 'package:dailymoo/src/infrastructure/repositories/transaction.dart';
import 'package:dailymoo/src/presentation/shared/base.dart';

class TransactionListController extends BaseController {
  RecentTransaction _recentTransaction = new RecentTransaction(transaction: []);
  RecentTransaction get recentTransaction => _recentTransaction;

  resetInitValue() {
    _recentTransaction.transaction = [];
    notifyListeners();
  }

  int _count = 0;
  int get count => _count;

  bool _isEmpty = false;
  bool get isEmpty => _isEmpty;

  initValue() {
    _recentTransaction = new RecentTransaction(transaction: []);
    _count = 0;
    _isEmpty = false;
    notifyListeners();
  }

  updateCounter() {
    _count++;
    getRecentTransaction();
  }

  Future<void> getRecentTransaction() async {
    try {
      setAppState(AppState.Busy);
      showLoading();
      Either<ApiError, RecentTransaction> _response =
          await TransactionImplementation()
              .getRecentTransactions(skip: "$_count");
      _response.fold(
        (error) => debugPrint(error.message),
        (transaction) {
          if (transaction.transaction!.isNotEmpty) {
            if (_recentTransaction.transaction!.isNotEmpty) {
              _recentTransaction.transaction!.addAll(transaction.transaction!);
            } else {
              _recentTransaction = transaction;
            }
          } else {
            _isEmpty = true;
          }
        },
      );
      setAppState(AppState.Idle);
      closeLoading();
    } catch (e, stacktrace) {
      sendBugReport(error: e, stacktrace: stacktrace);
      setAppState(AppState.Idle);
      closeLoading();
    }
  }
}
