import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../domain/chat_repository.dart';
import '../domain/message.dart';

@LazySingleton(as: ChatRepository)
class MockChatRepository implements ChatRepository {
  final _uuid = const Uuid();

  @override
  Future<Message> sendMessage(String text) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock AI logic
    String responseText = _generateResponse(text);

    return Message(
      id: _uuid.v4(),
      content: responseText,
      sender: MessageSender.bot,
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<List<Message>> getHistory() async {
    return [];
  }

  String _generateResponse(String input) {
    if (input.toLowerCase().contains('hello')) {
      return "Hello! I am your Legal AI Assistant. How can I help you today?";
    } else if (input.toLowerCase().contains('contract')) {
      return "I can help you review or draft contracts. **Contract law** generally requires: \n\n1. Offer\n2. Acceptance\n3. Consideration\n4. Capacity\n5. Legality\n\nWhat specific aspect of a contract do you need help with?";
    } else {
      return "That's an interesting legal question regarding \"*$input*\". \n\nBased on general principles, I would suggest consulting with a qualified attorney for specific advice. However, I can provide some general information if you can elaborate.";
    }
  }
}
