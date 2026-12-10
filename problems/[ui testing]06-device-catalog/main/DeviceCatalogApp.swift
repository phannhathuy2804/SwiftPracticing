import SwiftUI

@main
struct DeviceCatalogApp: App {
    var body: some Scene {
        Window("Device Catalog", id: "catalog") {
            DeviceCatalogView()
        }
        .defaultSize(width: 640, height: 380)
    }
}

private struct DeviceCatalogView: View {
    private struct Device: Identifiable {
        let id: String
        let name: String
        let category: String
    }

    private let devices = [
        Device(id: "ipad-air", name: "iPad Air", category: "Tablet"),
        Device(id: "macbook-air", name: "MacBook Air", category: "Laptop"),
        Device(id: "mac-mini", name: "Mac mini", category: "Desktop"),
        Device(id: "studio-display", name: "Studio Display", category: "Display"),
    ]

    @State private var query = ""
    @State private var selectedID: Device.ID?

    private var visibleDevices: [Device] {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !term.isEmpty else { return devices }
        return devices.filter { $0.name.lowercased().contains(term) }
    }

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    TextField("Search devices", text: $query)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("catalogSearch")

                    Button("Clear") { query = "" }
                        .disabled(query.isEmpty)
                        .accessibilityIdentifier("clearSearch")
                }

                Text(visibleDevices.count == 1 ? "1 result" : "\(visibleDevices.count) results")
                    .foregroundStyle(.secondary)
                    .accessibilityIdentifier("resultCount")

                if visibleDevices.isEmpty {
                    Text("No devices found")
                        .accessibilityIdentifier("noResults")
                }

                ForEach(visibleDevices) { device in
                    Button {
                        selectedID = device.id
                    } label: {
                        Text(device.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .controlSize(.large)
                    .tint(device.id == selectedID ? .accentColor : nil)
                    .accessibilityIdentifier("device-\(device.id)")
                }

                Spacer(minLength: 0)
            }
            .padding(20)
            .frame(width: 280)

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                if let device = visibleDevices.first(where: { $0.id == selectedID }) {
                    Text(device.name)
                        .font(.title.bold())
                        .accessibilityIdentifier("selectedDeviceName")

                    Text(device.category)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("selectedDeviceCategory")
                } else {
                    Text("Select a device")
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("noSelection")
                }
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
        .frame(minWidth: 560, minHeight: 320)
        .onChange(of: query) {
            if let selectedID, !visibleDevices.contains(where: { $0.id == selectedID }) {
                self.selectedID = nil
            }
        }
    }
}
