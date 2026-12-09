import SwiftUI

@main
struct DesktopChecklistApp: App {
    var body: some Scene {
        Window("Desktop Checklist", id: "checklist") {
            ChecklistView()
        }
        .defaultSize(width: 460, height: 380)
    }
}

private struct ChecklistView: View {
    private struct Item: Identifiable {
        let id: Int
        let title: String
        var isComplete = false
    }

    @State private var items = [Item(id: 1, title: "Review build"), Item(id: 2, title: "Share notes")]
    @State private var draft = ""
    @State private var showCompleted = false

    private var trimmedDraft: String {
        draft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var remainingCount: Int {
        items.count(where: { !$0.isComplete })
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Checklist")
                .font(.largeTitle.bold())

            HStack {
                TextField("New task", text: $draft)
                    .textFieldStyle(.roundedBorder)
                    .accessibilityIdentifier("taskInput")

                Button("Add", action: addTask)
                    .buttonStyle(.borderedProminent)
                    .disabled(trimmedDraft.isEmpty)
                    .accessibilityIdentifier("addTask")
            }

            HStack {
                Text(remainingCount == 1 ? "1 task remaining" : "\(remainingCount) tasks remaining")
                    .accessibilityIdentifier("remainingCount")

                Spacer()

                Toggle("Show completed", isOn: $showCompleted)
                    .toggleStyle(.checkbox)
                    .accessibilityIdentifier("showCompleted")
            }

            Divider()

            if remainingCount == 0 && !showCompleted {
                Text("No open tasks")
                    .foregroundStyle(.secondary)
                    .accessibilityIdentifier("emptyState")
            }

            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach($items) { $item in
                        if showCompleted || !item.isComplete {
                            Toggle(item.title, isOn: $item.isComplete)
                                .toggleStyle(.checkbox)
                                .accessibilityIdentifier("task-\(item.id)")
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(24)
        .frame(minWidth: 360, minHeight: 280)
    }

    private func addTask() {
        let title = trimmedDraft
        guard !title.isEmpty else { return }
        items.append(Item(id: items.count + 1, title: title))
        draft = ""
    }
}
