# Problem 05 — Test a macOS checklist

Write XCUITests for a small native macOS checklist. The SwiftUI app is complete.
Your job is to launch it, interact with its controls, and assert what a user
would see. Aim for 30–40 minutes.

## Behavior

- Each launch starts with two open tasks, **Review build** and **Share notes**.
  The counter says **2 tasks remaining** and **Show completed** is unchecked.
- **Add** is disabled when the input is empty or contains only whitespace.
  Adding a task trims leading and trailing whitespace, appends an unchecked
  task, clears the field, and updates the counter. Identical titles are allowed.
- Checking a task completes it and reduces the open count. Completed tasks
  disappear when **Show completed** is unchecked. When it is checked, all tasks
  appear in their original order, with completed tasks checked.
- Unchecking a completed task reopens it and increases the open count.
  Changing **Show completed** affects visibility only.
- With one open task the counter says **1 task remaining**. With zero it says
  **0 tasks remaining**, and **No open tasks** appears when completed tasks are
  hidden.

## Accessibility identifiers

| Control | Identifier |
| --- | --- |
| New task text field | `taskInput` |
| Add button | `addTask` |
| Remaining count label | `remainingCount` |
| Show completed checkbox | `showCompleted` |
| Seeded task checkboxes | `task-1`, `task-2` |
| New task checkboxes | `task-3`, `task-4`, and so on |
| Empty-state label | `emptyState` |

## Your task

Try writing your own `@MainActor` tests before reading the example solutions.
Launch a fresh `XCUIApplication()` for each test and exercise adding a task,
completing and reopening a task, and reaching the empty state. Assert the
relevant button state, row visibility, and counter text. The macOS static text
exposes its text through the element's `value`. Use `waitForExistence(timeout:)`
when waiting for an element to appear. For a trimming test, a single trailing
space avoids triggering the macOS double-space period shortcut.

Open `DesktopChecklist.xcodeproj` in Xcode and select the **DesktopChecklist**
scheme and **My Mac** destination. Use **⌘R** to explore the app and **⌘U** to
run the example solutions in `tests/DesktopChecklistUITests.swift`. From the
repository root, you can also run

```sh
xcodebuild test \
  -project problems/05-desktop-checklist/DesktopChecklist.xcodeproj \
  -scheme DesktopChecklist -destination 'platform=macOS' \
  -parallel-testing-enabled NO
```

## Interview follow-up

If two tasks have the same title, how would your test prove that checking one
leaves the other open?
