# Research: Flutter Task Manager Persistence

## Goal
Resolve technical constraints pertaining to local persistence and offline mechanisms required by the task manager specifications.

## Clarifications Resolved

1. **How to perform LocalStorage on Web/Mobile consistently without native databases?**
   - *Decision*: Adopt `shared_preferences`.
   - *Rationale*: It's a cross-platform plugin that handles NSUserDefaults on iOS, SharedPreferences on Android, and window.localStorage on Web natively. It supports serializing basic collections and strings via `json.encode/decode`.
   - *Alternatives considered*: `sqflite` (Too heavy, non-web friendly by default), `hive` (Fast but has higher setup overhead for an MVP task manager).

2. **How to protect routing dynamically post-login?**
   - *Decision*: Utilize `Navigator.pushReplacement` for login.
   - *Rationale*: A simple push mechanism removes the login page from the immediate stack, effectively ensuring the user cannot navigate back by generic back-button means. For absolute hard barriers, `Navigator.pushAndRemoveUntil(route, (r) => false)` clears the entire stack. We will adopt the latter for optimal safety.

3. **State Management without external tools**
   - *Decision*: Standard `StatefulWidget` updates (`setState`).
   - *Rationale*: The scope is confined to basically a single list screen and an edit form screen. Emitting UI state via `setState` over an asynchronous storage wrapper avoids external complexities and keeps the project dependencies perfectly lean.
