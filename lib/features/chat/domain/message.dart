import 'package:equatable/equatable.dart';

enum MessageSender { user, bot }

class Message extends Equatable {
  final String id;
  final String content;
  final MessageSender sender;
  final DateTime timestamp;

  const Message({
    required this.id,
    required this.content,
    required this.sender,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [id, content, sender, timestamp];
}
