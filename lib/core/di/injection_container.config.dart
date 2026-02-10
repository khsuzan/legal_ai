// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/chat/data/mock_chat_repository.dart' as _i897;
import '../../features/chat/domain/chat_repository.dart' as _i963;
import '../../features/chat/presentation/bloc/chat_bloc.dart' as _i65;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i963.ChatRepository>(() => _i897.MockChatRepository());
    gh.factory<_i65.ChatBloc>(() => _i65.ChatBloc(gh<_i963.ChatRepository>()));
    return this;
  }
}
