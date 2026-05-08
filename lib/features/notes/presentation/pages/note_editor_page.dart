import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_feedback.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/note.dart';
import '../cubit/note_editor_cubit.dart';
import '../cubit/note_editor_state.dart';

class NoteEditorPayload {
  const NoteEditorPayload({required this.note});

  final Note note;
}

class NoteEditorPage extends StatefulWidget {
  const NoteEditorPage({
    this.noteId,
    this.payload,
    super.key,
  });

  final String? noteId;
  final NoteEditorPayload? payload;

  @override
  State<NoteEditorPage> createState() => _NoteEditorPageState();
}

class _NoteEditorPageState extends State<NoteEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;

  bool get _isEditing => widget.payload != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.payload?.note.title);
    _contentController = TextEditingController(
      text: widget.payload?.note.content,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NoteEditorCubit, NoteEditorState>(
      listener: (context, state) {
        if (state.status == NoteEditorStatus.success) {
          showAppSnackBar(
            context,
            _isEditing ? 'Note updated beautifully.' : 'Note created beautifully.',
            tone: AppSnackBarTone.success,
          );
          context.read<NoteEditorCubit>().reset();
          context.pop();
          return;
        }

        if (state.status == NoteEditorStatus.failure &&
            state.errorMessage != null) {
          showAppSnackBar(
            context,
            state.errorMessage!,
            tone: AppSnackBarTone.error,
          );
        }
      },
      child: AppScaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Edit note' : 'New note'),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isEditing
                      ? 'Refine the note and keep the timeline current.'
                      : 'Capture the idea before it slips away.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.xl),
                AppTextField(
                  controller: _titleController,
                  labelText: 'Title',
                  hintText: 'Quarterly roadmap',
                  prefixIcon: const Icon(Icons.title_rounded),
                  validator: Validators.noteTitle,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: _contentController,
                  labelText: 'Content',
                  hintText: 'Write something meaningful...',
                  prefixIcon: const Icon(Icons.notes_rounded),
                  maxLines: 14,
                ),
                const SizedBox(height: AppSpacing.xl),
                BlocBuilder<NoteEditorCubit, NoteEditorState>(
                  builder: (context, state) {
                    return AppButton(
                      label: _isEditing ? 'Save changes' : 'Create note',
                      isLoading: state.status == NoteEditorStatus.saving,
                      onPressed: () {
                        if (_formKey.currentState?.validate() != true) return;
                        context.read<NoteEditorCubit>().save(
                              existingId: widget.noteId,
                              createdAt: widget.payload?.note.createdAt,
                              title: _titleController.text,
                              content: _contentController.text,
                            );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
