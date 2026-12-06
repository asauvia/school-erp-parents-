import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dartz/dartz.dart';

// Core imports
import 'package:parents/core/storage/local_storage.dart';
import 'package:parents/core/storage/secure_storage.dart';
import 'package:parents/core/network/network_info.dart';

// Auth feature
import 'package:parents/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:parents/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:parents/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:parents/features/auth/domain/usecases/login.dart';
import 'package:parents/features/auth/domain/usecases/logout.dart';
import 'package:parents/features/auth/domain/usecases/get_current_user.dart';
import 'package:parents/features/auth/presentation/bloc/auth_cubit.dart';

// Children feature
import 'package:parents/features/children/data/datasources/child_local_datasource.dart';
import 'package:parents/features/children/data/repositories/child_repository_impl.dart';
import 'package:parents/features/children/domain/usecases/get_children.dart';
import 'package:parents/features/children/presentation/bloc/child_cubit.dart';

// Fees feature
import 'package:parents/features/fees/data/datasources/fee_local_datasource.dart';
import 'package:parents/features/fees/data/repositories/fee_repository_impl.dart';
import 'package:parents/features/fees/domain/usecases/get_fees.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  FlutterSecureStorage.setMockInitialValues({});

  late SharedPreferences mockPrefs;
  late LocalStorage localStorage;
  late SecureStorage secureStorage;
  late NetworkInfo networkInfo;

  setUp(() async {
    mockPrefs = await SharedPreferences.getInstance();
    localStorage = LocalStorageImpl(mockPrefs);
    secureStorage = SecureStorageImpl(const FlutterSecureStorage());
    networkInfo = NetworkInfoImpl();
  });

  group('Authentication Flow Unit Tests', () {
    test('Should authenticate successfully with correct credentials', () async {
      final remoteDS = DummyAuthRemoteDataSourceImpl();
      final localDS = AuthLocalDataSourceImpl(localStorage: localStorage, secureStorage: secureStorage);
      final repo = AuthRepositoryImpl(remoteDataSource: remoteDS, localDataSource: localDS, networkInfo: networkInfo);

      final loginUseCase = Login(repo);
      final logoutUseCase = Logout(repo);
      final getCurrentUserUseCase = GetCurrentUser(repo);

      final cubit = AuthCubit(
        loginUseCase: loginUseCase,
        logoutUseCase: logoutUseCase,
        getCurrentUserUseCase: getCurrentUserUseCase,
      );

      expect(cubit.state, equals(AuthInitial()));

      await cubit.login('parent@example.com', 'password123');

      expect(cubit.state, isA<Authenticated>());
      final authUser = (cubit.state as Authenticated).user;
      expect(authUser.email, equals('parent@example.com'));
      expect(authUser.name, equals('Alexander Pierce'));
    });

    test('Should fail login when credentials are invalid', () async {
      final remoteDS = DummyAuthRemoteDataSourceImpl();
      final localDS = AuthLocalDataSourceImpl(localStorage: localStorage, secureStorage: secureStorage);
      final repo = AuthRepositoryImpl(remoteDataSource: remoteDS, localDataSource: localDS, networkInfo: networkInfo);

      final loginUseCase = Login(repo);
      final logoutUseCase = Logout(repo);
      final getCurrentUserUseCase = GetCurrentUser(repo);

      final cubit = AuthCubit(
        loginUseCase: loginUseCase,
        logoutUseCase: logoutUseCase,
        getCurrentUserUseCase: getCurrentUserUseCase,
      );

      await cubit.login('wrong@email.com', 'wrong_pass');
      expect(cubit.state, isA<AuthError>());
    });
  });

  group('Student Children Flow Unit Tests', () {
    test('Should load list of children and change active selection successfully', () async {
      final localDS = ChildLocalDataSourceImpl();
      final repo = ChildRepositoryImpl(localDataSource: localDS);
      final getChildrenUseCase = GetChildren(repo);

      final cubit = ChildCubit(getChildrenUseCase: getChildrenUseCase);

      expect(cubit.state, equals(ChildInitial()));

      await cubit.loadChildren();

      expect(cubit.state, isA<ChildLoaded>());
      final loadedState = cubit.state as ChildLoaded;
      expect(loadedState.children.length, equals(2));
      expect(loadedState.selectedChild.id, equals('child_201'));

      // Switch to second child
      final secondChild = loadedState.children[1];
      cubit.selectChild(secondChild);

      final updatedState = cubit.state as ChildLoaded;
      expect(updatedState.selectedChild.id, equals('child_202'));
      expect(updatedState.selectedChild.name, equals('Leo Pierce'));
    });
  });

  group('Finance & Fees Calculations Unit Tests', () {
    test('Should calculate outstanding fee balance aggregation correctly', () async {
      final localDS = FeeLocalDataSourceImpl();
      final repo = FeeRepositoryImpl(localDataSource: localDS);
      final getFeesUseCase = GetFees(repo);

      final result = await getFeesUseCase('child_201');

      expect(result.isRight(), isTrue);
      result.fold(
        (failure) => fail('Should not return failure'),
        (feesList) {
          final unpaidFees = feesList.where((item) => item.status == 'Unpaid').toList();
          final totalOutstanding = unpaidFees.fold(0.0, (val, item) => val + item.amount);

          // Emily Pierce child_201: Academic Term 2 Tuition ($1500) + Transportation ($300) = $1800
          expect(totalOutstanding, equals(1800.0));
        },
      );
    });
  });
}
