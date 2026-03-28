---
description: "Task list for Flutter Task Manager implementation"
---

# Tasks: Flutter Task Manager

**Input**: Design documents from `specs/001-flutter-task-manager/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Initialize Flutter project via `flutter create . --platforms web,android,ios`
- [x] T002 Update `pubspec.yaml` with `shared_preferences` dependency
- [x] T003 Create project structure corresponding to `lib/models`, `lib/services`, and `lib/screens`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T004 [P] Create base `Task` model with `id`, `title`, `description`, `isCompleted` and JSON serialization in `lib/models/task.dart`
- [x] T005 [P] Setup base `StorageService` interface in `lib/services/storage_service.dart` for future operations
- [x] T006 Setup minimal `main.dart` resetting boilerplate and pointing default route to Login

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Mock Authentication & Navigation Protection (Priority: P1) 🎯 MVP

**Goal**: Users must log in via "admin"/"admin" and be protected from returning to login via routing.

**Independent Test**: Ensure the user correctly processes login input and handles routing lock via `pushReplacement`.

### Implementation for User Story 1

- [x] T007 [P] [US1] Create UI structure for `LoginScreen` in `lib/screens/login_screen.dart` with username/password inputs
- [x] T008 [US1] Implement hardcoded validation logic inside `LoginScreen`
- [x] T009 [US1] Execute `Navigator.pushReplacement` upon successful login, aiming at placeholder `HomeScreen`
- [x] T010 [US1] Integrate `main.dart` `initialRoute` matching `LoginScreen`

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently

---

## Phase 4: User Story 2 - Task Management List (Priority: P1)

**Goal**: Display all created task items and toggle their completion states.

**Independent Test**: Load the screen and see an empty state, or pre-feed the `StorageService` and ensure UI reacts. Toggle checkbox to visually reflect.

### Implementation for User Story 2

- [x] T011 [P] [US2] Implement actual LocalStorage CRUD operations inside `lib/services/storage_service.dart` (`getTasks`, `saveTasks`)
- [x] T012 [P] [US2] Create basic `HomeScreen` stateful widget in `lib/screens/home_screen.dart` handling empty lists
- [x] T013 [US2] Add `ListView.builder` inside `HomeScreen` invoking `StorageService.getTasks`
- [x] T014 [US2] Render `ListTile` for each Task including Edit/Delete icons and `Checkbox`
- [x] T015 [US2] Wire the `Checkbox` `onChanged` to modify the completion state and call `StorageService` + `setState`

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently

---

## Phase 5: User Story 3 - Create and Edit Tasks (Priority: P2)

**Goal**: Unified form interface capable of new insertions and old updates.

**Independent Test**: Route to the screen, ensure title blocks submission if empty, and output propagates properly back to the `HomeScreen`.

### Implementation for User Story 3

- [x] T016 [P] [US3] Create `TaskFormScreen` in `lib/screens/task_form_screen.dart` receiving an optional `Task` argument
- [x] T017 [US3] Add `TextFormField` validation logic enforcing mandatory Title
- [x] T018 [US3] Implement dynamic Save logic (Update if Task exists vs Add if new) in `TaskFormScreen`
- [x] T019 [US3] Wire FAB on `HomeScreen` to `Navigator.push` to `TaskFormScreen`
- [x] T020 [US3] Wire "Edit" icon on `HomeScreen` `ListTile` to `Navigator.push` passing the specific `Task`
- [x] T021 [US3] Ensure `HomeScreen` re-fetches tasks upon `Future` return from `TaskFormScreen`

**Checkpoint**: All user stories up to P2 should now be independently functional

---

## Phase 6: User Story 4 - Confirmed Task Deletion (Priority: P2)

**Goal**: Delete a task utilizing an explicit confirmation prompt.

**Independent Test**: Click Delete, observe the dialog, select Cancel (ensure no delete), click real confirm (ensure localized delete).

### Implementation for User Story 4

- [x] T022 [US4] Implement an `AlertDialog` confirmation inside the "Delete" icon's `onPressed` on `HomeScreen`
- [x] T023 [US4] Wire the dialog 'Confirm' action to remove from `StorageService` and `setState` the list

**Checkpoint**: All specified features are intact.

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [x] T024 [P] Run `flutter analyze` and resolve any missing const modifiers or structural warnings
- [x] T025 [P] Run simple widget verifications (Validation)
- [x] T026 Manual test confirming LocalStorage persistence correctly survives a hard refresh (specially via `flutter run -d chrome`)

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3+)**: All depend on Foundational phase completion
- **Polish (Final Phase)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1**: Independent
- **User Story 2**: Independent (relies heavily on the foundational Storage Service wrapper)
- **User Story 3**: Relies on User Story 2 to actually demonstrate list additions.
- **User Story 4**: Relies on User Story 2's list render and Storage.

### Parallel Opportunities

- Any models and foundational setup tasks marked `[P]` can be generated simultaneously.
- UI Screens mapped out (Login, Home, TaskForm) can be scaffolded concurrently and stitched together via router afterwards.
