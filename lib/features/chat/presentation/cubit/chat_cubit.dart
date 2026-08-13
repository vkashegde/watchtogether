import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:watch_together/core/utils/result.dart';
import 'package:watch_together/features/chat/domain/entities/message.dart';
import 'package:watch_together/features/chat/domain/repositories/chat_repository.dart';
import 'package:watch_together/features/chat/presentation/cubit/chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit({
    required String roomId,
    required String userId,
    required ChatRepository chatRepository,
  })  : _roomId = roomId,
        _userId = userId,
        _chatRepository = chatRepository,
        super(const ChatState()) {
    _load();
  }

  final String _roomId;
  final String _userId;
  final ChatRepository _chatRepository;
  StreamSubscription<Message>? _newMessagesSubscription;

  Future<void> _load() async {
    final result = await _chatRepository.getMessages(_roomId);
    switch (result) {
      case Success(:final data):
        emit(state.copyWith(messages: data, isLoading: false));
      case ResultError(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }

    _newMessagesSubscription = _chatRepository.watchNewMessages(_roomId).listen((message) {
      emit(state.copyWith(messages: [...state.messages, message]));
    });
  }

  Future<void> submit(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final result = await _chatRepository.sendMessage(
      roomId: _roomId,
      userId: _userId,
      text: trimmed,
    );
    if (result case ResultError(:final failure)) {
      emit(state.copyWith(errorMessage: failure.message));
    }
  }

  @override
  Future<void> close() {
    unawaited(_newMessagesSubscription?.cancel());
    return super.close();
  }
}
