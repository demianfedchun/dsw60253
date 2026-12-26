import 'dart:async';

import 'package:dsw60253/database/database_helper.dart';
import 'package:dsw60253/models/note_model.dart';
import 'package:dsw60253/services/auth_service.dart';
import 'package:dsw60253/utils/app_colors.dart';
import 'package:dsw60253/views/home/note_form_view.dart';
import 'package:dsw60253/views/login/login_views.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final AuthService _authService = AuthService();
  List<NoteModel> _notes = <NoteModel>[];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    unawaited(_loadNotes());
  }

  Future<void> _loadNotes() async {
    final items = await DatabaseHelper.instance.getNotes();
    if (!mounted) {
      return;
    }
    setState(() {
      _notes = items;
      _isLoading = false;
    });
  }

  Future<void> _openForm({NoteModel? note}) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => NoteFormView(note: note),
      ),
    );

    if (changed ?? false) {
      await _loadNotes();
    }
  }

  Future<void> _logout() async {
    await _authService.setLoggedIn(value: false);
    if (!mounted) {
      return;
    }
    await Navigator.pushReplacement<void, void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const LoginView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.purpleColor,
        foregroundColor: AppColors.whiteColor,
        title: const Text('My Tasks (SQLite)'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              unawaited(_logout());
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.purpleColor,
        foregroundColor: AppColors.whiteColor,
        onPressed: () {
          unawaited(_openForm());
        },
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _notes.isEmpty
          ? const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No tasks yet. Tap + to add your first task!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: AppColors.hintColor,
            ),
          ),
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: _notes.map((note) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                onTap: () {
                  unawaited(_openForm(note: note));
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackgroundColor,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppColors.borderPurpleColor,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              note.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: AppColors.purpleColor,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.edit_outlined,
                            size: 20,
                            color: AppColors.purpleColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        note.description,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Updated: ${note.updatedAt}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.hintColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
