import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/router/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/debouncer.dart';
import '../../../../core/widgets/app_feedback.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../auth/presentation/cubit/session_cubit.dart';
import '../../domain/entities/note.dart';
import '../cubit/notes_cubit.dart';
import '../cubit/notes_state.dart';
import '../widgets/note_card.dart';
import '../widgets/note_search_bar.dart';
import '../widgets/note_shimmer_card.dart';
import '../widgets/notes_empty_state.dart';
import 'note_editor_page.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final _searchController = TextEditingController();
  final _debouncer = Debouncer(delay: const Duration(milliseconds: 180));

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotesCubit>().bindCurrentUser();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((SessionCubit cubit) => cubit.state.user);
    final textTheme = Theme.of(context).textTheme;

    return BlocListener<NotesCubit, NotesState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage != null,
      listener: (context, state) {
        showAppSnackBar(
          context,
          state.errorMessage!,
          tone: AppSnackBarTone.error,
        );
      },
      child: AppScaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () async {
            await context.push(RoutePaths.createNote);
            if (!context.mounted) return;
            context.read<NotesCubit>().bindCurrentUser(force: true);
          },
          icon: const Icon(Icons.add_rounded),
          label: const Text('New note'),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.lg,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFFFF9EC), Color(0xFFFFF1C7)],
                  ),
                  border: Border.all(color: AppColors.line.withValues(alpha: 0.75)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1A7A5608),
                      blurRadius: 30,
                      offset: Offset(0, 16),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Private workspace',
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.brand,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text('NoteSphere', style: textTheme.displaySmall),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            user?.email ?? '',
                            style: textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final confirmed = await showConfirmationDialog(
                          context,
                          title: 'Log out from NoteSphere?',
                          message:
                              'You will return to the sign-in screen, while your notes remain safely synced.',
                          confirmLabel: 'Log out',
                          icon: Icons.logout_rounded,
                          isDestructive: true,
                        );
                        if (!confirmed || !context.mounted) return;
                        await context.read<SessionCubit>().logout();
                        if (!context.mounted) return;
                        showAppSnackBar(
                          context,
                          'You have been logged out.',
                          tone: AppSnackBarTone.success,
                        );
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.7),
                        foregroundColor: AppColors.ink,
                        side: BorderSide(
                          color: AppColors.line.withValues(alpha: 0.85),
                        ),
                        padding: const EdgeInsets.all(14),
                      ),
                      icon: const Icon(Icons.logout_rounded),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              NoteSearchBar(
                controller: _searchController,
                onChanged: (value) {
                  _debouncer.run(
                    () => context.read<NotesCubit>().updateQuery(value),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: BlocSelector<NotesCubit, NotesState,
                    ({NotesStatus status, List<Note> notes, String query})>(
                  selector: (state) => (
                    status: state.status,
                    notes: state.filteredNotes,
                    query: state.searchQuery,
                  ),
                  builder: (context, state) {
                    if (state.status == NotesStatus.loading ||
                        state.status == NotesStatus.initial) {
                      return ListView.separated(
                        itemCount: 4,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.md),
                        itemBuilder: (_, _) => const NoteShimmerCard(),
                      );
                    }

                    if (state.notes.isEmpty) {
                      final hasQuery = state.query.trim().isNotEmpty;
                      return Center(
                        child: NotesEmptyState(
                          title: hasQuery ? 'No matching notes' : 'No notes yet',
                          message: hasQuery
                              ? 'Try another title keyword or clear the search.'
                              : 'Create your first note to start building your space.',
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: state.notes.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (context, index) {
                        final note = state.notes[index];
                        return NoteCard(
                          note: note,
                          onTap: () async {
                            await context.push(
                              RoutePaths.editNote(note.id),
                              extra: NoteEditorPayload(note: note),
                            );
                            if (!context.mounted) return;
                            context.read<NotesCubit>().bindCurrentUser(
                              force: true,
                            );
                          },
                          onDelete: () async {
                            final confirmed = await showConfirmationDialog(
                              context,
                              title: 'Delete this note?',
                              message:
                                  'This will permanently remove it from your private workspace.',
                              confirmLabel: 'Delete note',
                              icon: Icons.delete_outline_rounded,
                              isDestructive: true,
                            );
                            if (!confirmed || !context.mounted) return;
                            final deleted = await context.read<NotesCubit>().delete(
                                  note.id,
                                );
                            if (!context.mounted) return;
                            if (deleted) {
                              showAppSnackBar(
                                context,
                                'Note deleted.',
                                tone: AppSnackBarTone.success,
                              );
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
