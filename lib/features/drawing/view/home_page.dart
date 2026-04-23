import 'package:cola_draw/data/repositories/drawing_repository.dart';
import 'package:cola_draw/data/services/auth_service.dart';
import 'package:cola_draw/features/drawing/cubit/drawing_cubit.dart';
import 'package:cola_draw/features/drawing/view/drawing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _roomController = TextEditingController();

  @override
  void dispose() {
    _roomController.dispose();
    super.dispose();
  }

  void _joinRoom() {
    final roomName = _roomController.text.trim();
    if (roomName.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => DrawingCubit(
              // Read both the repository and the service from the context
              drawingRepository: context.read<DrawingRepository>(),
              authService: context.read<AuthService>(),
            ),
            child: DrawingPage(roomId: roomName),
          ),
        ),
      );
    } else {
      // Show an error if the room name is empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a room name!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Collaborative Whiteboard',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: _roomController,
                decoration: const InputDecoration(
                  labelText: 'Enter Room Name',
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _joinRoom(),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _joinRoom,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Join or Create Room'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
