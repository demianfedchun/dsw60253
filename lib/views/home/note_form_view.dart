import 'dart:async';

import 'package:dsw60253/database/database_helper.dart';
import 'package:dsw60253/models/note_model.dart';
import 'package:dsw60253/utils/app_colors.dart';
import 'package:dsw60253/views/widgets/basic_text_form_field.dart';
import 'package:flutter/material.dart';

class NoteFormView extends StatefulWidget {
  const NoteFormView({super.key, this.note});

  final NoteModel? note;

  @override
  State<NoteFormView> createState() => _NoteFormViewState();
}

class _NoteFormViewState extends State<NoteFormView> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String? _titleError;
  String? _descriptionError;

  bool get _isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _titleController.text = widget.note!.title;
      _descriptionController.text = widget.note!.description;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _formattedNow() {
    final now = DateTime.now();
    final year = now.year.toString();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return '$year-$month-$day $hour:$minute';
  }

  Future<void> _saveNote() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      setState(() {
        _titleError = title.isEmpty ? 'Title cannot be empty' : null;
        _descriptionError =
        description.isEmpty ? 'Description cannot be empty' : null;
      });
      return;
    }

    final note = NoteModel(
      id: widget.note?.id,
      title: title,
      description: description,
      updatedAt: _formattedNow(),
    );

    if (_isEditing) {
      await DatabaseHelper.instance.updateNote(note);
    } else {
      await DatabaseHelper.instance.insertNote(note);
    }

    if (!mounted) {
      return;
    }
    Navigator.pop(context, true);
  }

  Future<void> _deleteNote() async {
    final id = widget.note?.id;
    if (id == null) {
      return;
    }

    await DatabaseHelper.instance.deleteNote(id);

    if (!mounted) {
      return;
    }
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.purpleColor,
        foregroundColor: AppColors.whiteColor,
        title: Text(_isEditing ? 'Edit Task' : 'New Task'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 12),
              BasicTextFormField(
                controller: _titleController,
                hintText: 'Task title',
                prefixIcon: Icons.title,
                errorText: _titleError,
              ),
              const SizedBox(height: 24),
              BasicTextFormField(
                controller: _descriptionController,
                hintText: 'Task description',
                prefixIcon: Icons.description_outlined,
                errorText: _descriptionError,
                maxLines: 3,
              ),
              const SizedBox(height: 36),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonPurpleColor,
                    foregroundColor: AppColors.whiteColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    unawaited(_saveNote());
                  },
                  child: Text(
                    _isEditing ? 'Save Changes' : 'Add Task',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (_isEditing) ...<Widget>[
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.errorColor,
                      side: const BorderSide(
                        color: AppColors.errorColor,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      unawaited(_deleteNote());
                    },
                    icon: const Icon(Icons.delete_outline),
                    label: const Text(
                      'Delete Task',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
