import 'package:equatable/equatable.dart';
import 'package:watch_together/features/chat/domain/entities/message.dart';

class ChatState extends Equatable {
  const ChatState({
    this.messages = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  final List<Message> messages;
  final bool isLoading;
  final String? errorMessage;

  ChatState copyWith({
    List<Message>? messages,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [messages, isLoading, errorMessage];
}
