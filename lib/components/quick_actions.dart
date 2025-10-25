import 'package:ease_monie/screens/quick_actions/bank_to_bank.dart';
import 'package:ease_monie/screens/quick_actions/money_transfer.dart';
import 'package:ease_monie/screens/quick_actions/paybill.dart';
import 'package:ease_monie/screens/services/Charity.dart';
import 'package:ease_monie/screens/services/gift.dart';
import 'package:ease_monie/screens/services/insurance.dart';
import 'package:ease_monie/screens/services/loan.dart';
import 'package:ease_monie/screens/services/recharge.dart';
import 'package:flutter/material.dart';

final List<Widget> screens1 = [
  MoneyTransfer(),
  Paybill(),
  BankToBank()
];

final List<Widget> serviceScreens = [
  Recharge(),
  Charity(),
  Loan(),
  Gift(),
  Insurance(),
];

