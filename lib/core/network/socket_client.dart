import 'package:socket_io_client/socket_io_client.dart' as io;
import '../config/env.dart';
import '../storage/secure_token_storage.dart';

class SocketClient {
  SocketClient(this.storage, this.onMessage);
  final SecureTokenStorage storage;
  final void Function(String) onMessage;
  io.Socket? _socket;
  bool _wanted = false;

  Future<void> connect() async {
    if (_wanted) return;
    _wanted = true;
    final token = await storage.access;
    if (!_wanted || token == null) return;
    _socket = io.io(
        Uri.parse(Env.apiUrl).origin,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setAuth({'token': token})
            .enableForceNew()
            .disableAutoConnect()
            .build());
    _socket!.on('donation-request:changed',
            (data) => onMessage(data['message'].toString()));
    _socket!.connect();
  }

  void disconnect() {
    _wanted = false;
    _socket?.dispose();
    _socket = null;
  }
}
