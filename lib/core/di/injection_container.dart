import 'package:get_it/get_it.dart';
import 'package:watch_together/core/network/supabase_service.dart';
import 'package:watch_together/core/session/session_service.dart';
import 'package:watch_together/core/session/supabase_session_service.dart';
import 'package:watch_together/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:watch_together/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:watch_together/features/chat/domain/repositories/chat_repository.dart';
import 'package:watch_together/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:watch_together/features/home/presentation/cubit/home_cubit.dart';
import 'package:watch_together/features/media/data/repositories/livekit_media_repository.dart';
import 'package:watch_together/features/media/domain/repositories/media_repository.dart';
import 'package:watch_together/features/media/presentation/cubit/media_cubit.dart';
import 'package:watch_together/features/reactions/data/datasources/reactions_remote_datasource.dart';
import 'package:watch_together/features/reactions/data/repositories/reactions_repository_impl.dart';
import 'package:watch_together/features/reactions/domain/repositories/reactions_repository.dart';
import 'package:watch_together/features/reactions/presentation/cubit/reaction_cubit.dart';
import 'package:watch_together/features/room/data/datasources/room_remote_datasource.dart';
import 'package:watch_together/features/room/data/repositories/room_repository_impl.dart';
import 'package:watch_together/features/room/domain/repositories/room_repository.dart';
import 'package:watch_together/features/room/presentation/cubit/room_cubit.dart';

/// App-wide service locator. GetIt over `Provider`/`riverpod` because most
/// of what's registered here (repositories, datasources, the session
/// service) is *not* part of the widget tree and has no business being
/// resolved via `BuildContext`. Cubits are pulled out of [sl] at the
/// point they're provided via `BlocProvider`, not injected into widgets
/// directly.
final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  _registerCore();
  _registerRoomFeature();
  _registerHomeFeature();
  _registerChatFeature();
  _registerReactionsFeature();
  _registerMediaFeature();
}

void _registerCore() {
  sl.registerLazySingleton(() => SupabaseService.client);
  sl.registerLazySingleton<SessionService>(() => SupabaseSessionService(sl()));
}

void _registerRoomFeature() {
  sl.registerLazySingleton<RoomRemoteDataSource>(() => RoomRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<RoomRepository>(() => RoomRepositoryImpl(sl()));
  // Factory, not singleton: a fresh RoomCubit (and its participants
  // subscription) per room visit, disposed with RoomPage.
  sl.registerFactory(
    () => RoomCubit(sessionService: sl(), roomRepository: sl()),
  );
}

void _registerHomeFeature() {
  sl.registerFactory(
    () => HomeCubit(sessionService: sl(), roomRepository: sl()),
  );
}

void _registerChatFeature() {
  sl.registerLazySingleton<ChatRemoteDataSource>(() => ChatRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(sl()));
  sl.registerFactoryParam<ChatCubit, String, String>(
    (roomId, userId) => ChatCubit(roomId: roomId, userId: userId, chatRepository: sl()),
  );
}

void _registerReactionsFeature() {
  sl.registerLazySingleton<ReactionsRemoteDataSource>(
    () => ReactionsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ReactionsRepository>(() => ReactionsRepositoryImpl(sl()));
  sl.registerFactoryParam<ReactionCubit, String, String>(
    (roomId, userId) => ReactionCubit(
      roomId: roomId,
      userId: userId,
      reactionsRepository: sl(),
    ),
  );
}

void _registerMediaFeature() {
  sl.registerLazySingleton<MediaRepository>(LiveKitMediaRepository.new);
  sl.registerFactoryParam<MediaCubit, String, String>(
    (roomId, identity) => MediaCubit(roomId: roomId, identity: identity, mediaRepository: sl()),
  );
}
