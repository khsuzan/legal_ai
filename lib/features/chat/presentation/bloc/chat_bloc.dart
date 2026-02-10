import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';
import '../../domain/chat_repository.dart';
import '../../domain/message.dart';
import 'chat_event.dart';
import 'chat_state.dart';

@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepository _repository;
  final _uuid = const Uuid();

  ChatBloc(this._repository) : super(const ChatState()) {
    on<SendMessage>(_onSendMessage);
  }

  Future<void> _onSendMessage(
    SendMessage event,
    Emitter<ChatState> emit,
  ) async {
    final userMessage = Message(
      id: _uuid.v4(),
      content: event.text,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    );

    // Optimistically add user message and set typing state
    emit(
      state.copyWith(
        messages: List.from(state.messages)..insert(0, userMessage),
        isTyping: true,
        status: ChatStatus.loading,
      ),
    );

    try {
      final botResponse = await _repository.sendMessage(event.text);

      emit(
        state.copyWith(
          messages: List.from(state.messages)..insert(0, botResponse),
          isTyping: false,
          status: ChatStatus.success,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isTyping: false,
          status: ChatStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
