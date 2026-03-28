# Data Model: Flutter Task Manager

## Entities

### `Task`

Represents a unit of work or an objective tracked by the user.

- **id** (`String`): Unique identifier (e.g., UUID or `DateTime.now().millisecondsSinceEpoch.toString()`). Mandatory.
- **title** (`String`): The primary heading for the task. Mandatory. Length restricted gracefully by UI constraints.
- **description** (`String`): Supplementary details. Optional. Can be empty.
- **isCompleted** (`bool`): Toggle state for completion marking. Mandatory default to `false`.

## State Transitions
- **Create**: Inserts `Task` into the underlying serialized list in LocalStorage.
- **Toggle Completion**: Flips `isCompleted`; saves over the existing model.
- **Update**: Replaces `title` and/or `description`; saves over the existing model.
- **Delete**: Purges the `Task` from list by iterating `id`.

## Validation Rules
- Both create and update operations MUST be blocked at the Form UI layer if the text controller binding to `title` is `isEmpty` or entirely whitespace.
