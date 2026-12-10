# Problem 06 — Test a macOS device catalog

A small lab uses a catalog to look up its devices. The SwiftUI app is complete.
Write XCUITests for its search field, results list, and detail pane. Aim for
30–40 minutes.

## Behavior

- Each launch starts with an empty search, all four devices visible, and
  **Select a device** in the detail pane. **Clear** is disabled.
- Search updates as you type. It trims leading and trailing whitespace and
  matches any part of a device's name, ignoring case. An empty or
  whitespace-only query shows all devices. Filtered results retain their
  original order. Category text is excluded from the search.
- The count shows **1 result** for a single match and **N results** otherwise.
  When nothing matches, the count shows **0 results** and **No devices found**
  appears in the results pane.
- Clicking a result shows its name and category. Search keeps the selection
  while that device remains visible. If search hides it, the selection clears
  and the detail pane shows **Select a device**.
- **Clear** is enabled whenever the field contains text, including whitespace.
  It empties the field and restores all results. A selection that survived
  filtering remains selected. A selection cleared by filtering stays cleared.

| Device | Category | Row identifier |
| --- | --- | --- |
| iPad Air | Tablet | `device-ipad-air` |
| MacBook Air | Laptop | `device-macbook-air` |
| Mac mini | Desktop | `device-mac-mini` |
| Studio Display | Display | `device-studio-display` |

## Accessibility identifiers

| Element | Identifier |
| --- | --- |
| Search text field | `catalogSearch` |
| Clear button | `clearSearch` |
| Result count | `resultCount` |
| No-results message | `noResults` |
| Selected device name | `selectedDeviceName` |
| Selected device category | `selectedDeviceCategory` |
| Selection prompt | `noSelection` |

## Your task

In `tests/DeviceCatalogUITests.swift`, add `@MainActor` tests that launch a
fresh `XCUIApplication()`. Exercise a search with multiple matches, a search
with no matches, and searches that keep or clear the current selection. Check
the visible rows and the details as well as the result count. macOS static
text exposes its text through the element's `value`.

Open `DeviceCatalog.xcodeproj`, select the **DeviceCatalog** scheme and
**My Mac** destination, and press **⌘R** to explore. Press **⌘U** after adding
your tests, or run this command from the repository root.

```sh
xcodebuild test \
  -project problems/06-device-catalog/DeviceCatalog.xcodeproj \
  -scheme DeviceCatalog -destination 'platform=macOS' \
  -parallel-testing-enabled NO
```

## Interview follow-up

If search results were updated asynchronously, how would you wait for the
correct result set before checking which rows are visible?
