import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_manager.dart';
import 'core/utils/database_helper.dart';
import 'core/services/notification_service.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/auth_wrapper.dart';
import 'features/transactions/data/datasources/transaction_local_datasource.dart';
import 'features/transactions/data/repositories/transaction_repository_impl.dart';
import 'features/transactions/presentation/bloc/transaction_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize database
  final databaseHelper = DatabaseHelper();
  await databaseHelper.database;
  
  // Initialize notifications
  await NotificationService.initialize();
  
  runApp(MyApp(databaseHelper: databaseHelper));
}

class MyApp extends StatelessWidget {
  final DatabaseHelper databaseHelper;
  
  const MyApp({super.key, required this.databaseHelper});

  @override
  Widget build(BuildContext context) {
            return MultiBlocProvider(
              providers: [
                BlocProvider<AuthBloc>(
                  create: (context) => AuthBloc(
                    AuthRepositoryImpl(
                      AuthLocalDataSourceImpl(databaseHelper),
                    ),
                  ),
                ),
                BlocProvider<TransactionBloc>(
                  create: (context) => TransactionBloc(
                    TransactionRepositoryImpl(
                      TransactionLocalDataSource(databaseHelper),
                    ),
                  ),
                ),
                ChangeNotifierProvider<ThemeManager>(
                  create: (context) => ThemeManager(),
                ),
              ],
      child: Consumer<ThemeManager>(
        builder: (context, themeManager, child) {
          return MaterialApp(
            title: 'Finora',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeManager.themeMode,
                    home: const AuthWrapper(),
          );
        },
      ),
    );
  }
}