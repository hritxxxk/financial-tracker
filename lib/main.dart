// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Import Providers
import 'package:wealthstats/providers/finance_provider.dart';
import 'package:wealthstats/providers/theme_provider.dart';

// Import Models for Adapter Registration
import 'package:wealthstats/models/transaction.dart';
import 'package:wealthstats/models/investment.dart';
import 'package:wealthstats/models/financial_goal.dart';
import 'package:wealthstats/models/user_profile.dart';
import 'package:wealthstats/models/advice.dart';
import 'package:wealthstats/models/budget.dart';

// Import app widget
import 'package:wealthstats/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(TransactionAdapter());
  Hive.registerAdapter(InvestmentAdapter());
  Hive.registerAdapter(FinancialGoalAdapter());
  Hive.registerAdapter(UserProfileAdapter());
  Hive.registerAdapter(AdviceAdapter());
  Hive.registerAdapter(BudgetAdapter());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FinanceProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}