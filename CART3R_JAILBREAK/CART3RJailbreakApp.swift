
import SwiftUI
import UIKit

@main
struct CART3RJailbreakApp: App {
    var body: some Scene {
        WindowGroup {
            CommandCenterView()
                .preferredColorScheme(.dark)
        }
    }
}

enum CenterSection: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case device = "Device Intelligence"
    case compatibility = "Compatibility"
    case status = "Jailbreak Status"
    case packages = "Package Center"
    case tweaks = "Tweak Catalog"
    case diagnostics = "Diagnostics"
    case settings = "Settings"
    case about = "About"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .dashboard: "square.grid.2x2.fill"
        case .device: "iphone.gen3"
        case .compatibility: "checkmark.shield.fill"
        case .status: "lock.open.fill"
        case .packages: "shippingbox.fill"
        case .tweaks: "slider.horizontal.3"
        case .diagnostics: "waveform.path.ecg"
        case .settings: "gearshape.fill"
        case .about: "info.circle.fill"
        }
    }
}

struct CommandCenterView: View {
    @State private var selection: CenterSection = .dashboard
    @State private var command = ""
    @State private var output = "CART3R SYSTEM READY."
    @State private var accentGlow = true
    @State private var compactMode = false

    private let lime = Color(red: 0.68, green: 1.0, blue: 0.12)
    private let green = Color(red: 0.08, green: 0.35, blue: 0.18)

    private var deviceModel: String {
        UIDevice.current.model
    }

    private var iosVersion: String {
        UIDevice.current.systemVersion
    }

    private var deviceType: String {
        UIDevice.current.userInterfaceIdiom == .pad ? "iPad" : "iPhone"
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "2.0.0"
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            NavigationSplitView {
                List {
                    Section("CART3R COMMAND CENTER") {
                        ForEach(CenterSection.allCases) { item in
                            Button {
                                selection = item
                            } label: {
                                Label(item.rawValue, systemImage: item.symbol)
                                    .foregroundStyle(
                                        selection == item ? lime : .white
                                    )
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            .listRowBackground(
                                selection == item
                                    ? green.opacity(0.35)
                                    : Color.black
                            )
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(Color.black)
                .navigationTitle("CART3R")
                .navigationBarTitleDisplayMode(.large)

            } detail: {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        header
                        sectionContent
                    }
                    .padding(compactMode ? 14 : 20)
                    .frame(maxWidth: 900)
                    .frame(maxWidth: .infinity)
                }
                .background(Color.black)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Text("V\(appVersion)")
                            .font(.system(.caption, design: .monospaced))
                            .foregroundStyle(lime)
                    }
                }
            }
            .tint(lime)
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Circle()
                    .fill(lime)
                    .frame(width: 8, height: 8)
                    .shadow(color: lime, radius: accentGlow ? 8 : 0)

                Text("SYSTEM ONLINE")
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                    .tracking(2)
                    .foregroundStyle(lime)

                Spacer()

                Text("IOS / IPADOS")
                    .font(.system(.caption2, design: .monospaced))
                    .foregroundStyle(.gray)
            }

            Text("CART3R.JAILBREAK")
                .font(.system(size: 30, weight: .black, design: .rounded))
                .foregroundStyle(.white)
                .minimumScaleFactor(0.7)
                .lineLimit(1)

            Text(selection.rawValue.uppercased())
                .font(.system(.caption, design: .monospaced, weight: .semibold))
                .tracking(2)
                .foregroundStyle(lime)
        }
        .padding(18)
        .background(
            LinearGradient(
                colors: [green.opacity(0.48), .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(lime.opacity(0.7), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }

    @ViewBuilder
    private var sectionContent: some View {
        switch selection {
        case .dashboard:
            dashboard

        case .device:
            deviceIntelligence

        case .compatibility:
            compatibilityCenter

        case .status:
            jailbreakStatus

        case .packages:
            packageCenter

        case .tweaks:
            tweakCatalog

        case .diagnostics:
            diagnostics

        case .settings:
            settings

        case .about:
            about
        }
    }

    private var dashboard: some View {
        VStack(spacing: 14) {
            HStack(spacing: 10) {
                statCard("SYSTEM", value: "ONLINE", symbol: "checkmark.circle.fill")
                statCard("VERSION", value: appVersion, symbol: "number")
                statCard("DEVICE", value: deviceType, symbol: "iphone")
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("DEVICE OVERVIEW").sectionLabel(lime)

                infoRow("DEVICE", value: deviceModel)
                infoRow("IOS VERSION", value: iosVersion)
                infoRow("APPLICATION", value: "CART3R.JAILBREAK")
            }
            .panel()

            VStack(alignment: .leading, spacing: 12) {
                Text("QUICK ACCESS").sectionLabel(lime)

                LazyVGrid(
                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                    spacing: 10
                ) {
                    quickButton("Device Info", symbol: "iphone", target: .device)
                    quickButton("Compatibility", symbol: "checkmark.shield", target: .compatibility)
                    quickButton("Jailbreak Status", symbol: "lock.open", target: .status)
                    quickButton("Diagnostics", symbol: "waveform.path", target: .diagnostics)
                }
            }
            .panel()

            VStack(alignment: .leading, spacing: 10) {
                Text("COMMAND CONSOLE").sectionLabel(lime)

                HStack {
                    TextField("/help", text: $command)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .font(.system(.body, design: .monospaced))
                        .padding(12)
                        .background(Color.white.opacity(0.06))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    Button("RUN") {
                        runCommand()
                    }
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(lime)
                    .foregroundStyle(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                Text(output)
                    .font(.system(.footnote, design: .monospaced))
                    .foregroundStyle(lime)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
                    .background(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .panel()
        }
    }

    private var deviceIntelligence: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("DEVICE INFORMATION").sectionLabel(lime)

            infoCard(
                "DEVICE MODEL",
                value: deviceModel,
                symbol: "iphone.gen3",
                detail: "Device category reported by iOS."
            )

            infoCard(
                "PLATFORM",
                value: deviceType,
                symbol: "apple.logo",
                detail: "Detected interface device family."
            )

            infoCard(
                "IOS VERSION",
                value: iosVersion,
                symbol: "gearshape.2",
                detail: "Version reported by the operating system."
            )

            infoCard(
                "APPLICATION",
                value: "CART3R.JAILBREAK",
                symbol: "app",
                detail: "Native SwiftUI companion application."
            )

            infoCard(
                "APP VERSION",
                value: appVersion,
                symbol: "number",
                detail: "Installed application version."
            )

            notice(
                "DEVICE ACCESS",
                "This information uses public iOS APIs. Hardware identifiers and protected system information are not exposed by this basic companion app."
            )
        }
    }

    private var compatibilityCenter: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("COMPATIBILITY CENTER").sectionLabel(lime)

            infoCard(
                "CURRENT IOS",
                value: iosVersion,
                symbol: "iphone",
                detail: "Your currently installed iOS version."
            )

            infoCard(
                "DEVICE FAMILY",
                value: deviceType,
                symbol: "apple.logo",
                detail: "Detected device family."
            )

            VStack(alignment: .leading, spacing: 8) {
                Text("COMPATIBILITY VERIFICATION")
                    .foregroundStyle(lime)
                    .font(.system(.caption, design: .monospaced, weight: .bold))

                Text("Not yet verified")
                    .font(.title3.bold())
                    .foregroundStyle(.white)

                Text("Compatibility depends on the exact hardware model, iOS build, and jailbreak tool release. This app does not assume compatibility.")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .panel()

            notice(
                "IMPORTANT",
                "Check the official documentation of a jailbreak project before making compatibility decisions. Never install an unknown jailbreak package."
            )
        }
    }

    private var jailbreakStatus: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("JAILBREAK STATUS").sectionLabel(lime)

            Image(systemName: "lock.shield.fill")
                .font(.system(size: 48))
                .foregroundStyle(lime)
                .frame(maxWidth: .infinity)
                .padding(.top, 20)

            Text("STATUS NOT VERIFIED")
                .font(.system(.title3, design: .monospaced, weight: .bold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)

            Text("CART3R cannot reliably determine jailbreak status using ordinary public iOS APIs.")
                .font(.subheadline)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)

            notice(
                "NO FALSE RESULTS",
                "The app will not claim that your device is jailbroken or unjailbroken without reliable verification."
            )
        }
        .panel()
    }

    private var packageCenter: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("PACKAGE CENTER").sectionLabel(lime)

            Image(systemName: "shippingbox.fill")
                .font(.system(size: 42))
                .foregroundStyle(lime)

            Text("PACKAGE LIBRARY")
                .font(.title3.bold())
                .foregroundStyle(.white)

            Text("A future catalog for displaying package information, descriptions, versions, and sources.")
                .font(.subheadline)
                .foregroundStyle(.gray)

            notice(
                "INSTALLATION",
                "Package installation and system modification are not available in this version."
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .panel()
    }

    private var tweakCatalog: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("TWEAK CATALOG").sectionLabel(lime)

            catalogItem(
                "Interface Customization",
                detail: "Information about appearance-related tweaks.",
                symbol: "paintbrush.pointed.fill"
            )

            catalogItem(
                "Productivity",
                detail: "Explore productivity-oriented tweak concepts.",
                symbol: "bolt.fill"
            )

            catalogItem(
                "Accessibility",
                detail: "Explore accessibility customization concepts.",
                symbol: "accessibility"
            )

            catalogItem(
                "System Information",
                detail: "Learn about system-information utilities.",
                symbol: "info.circle.fill"
            )

            notice(
                "CATALOG MODE",
                "These are informational categories, not installed tweaks."
            )
        }
    }

    private var diagnostics: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("SYSTEM DIAGNOSTICS").sectionLabel(lime)

            infoRow("APP STATUS", value: "RUNNING")
            infoRow("IOS VERSION", value: iosVersion)
            infoRow("DEVICE", value: deviceModel)
            infoRow("DEVICE FAMILY", value: deviceType)
            infoRow("APP VERSION", value: appVersion)
            infoRow("INTERFACE", value: "SWIFTUI")

            Button {
                UIPasteboard.general.string = """
                CART3R.JAILBREAK DIAGNOSTICS
                App: \(appVersion)
                Device: \(deviceModel)
                Family: \(deviceType)
                iOS: \(iosVersion)
                Status: Running
                """

                output = "DIAGNOSTIC REPORT COPIED."
            } label: {
                Label("COPY DIAGNOSTIC REPORT", systemImage: "doc.on.doc")
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(lime)
                    .foregroundStyle(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
        }
        .panel()
    }

    private var settings: some View {
        VStack(spacing: 14) {
            Toggle("Neon glow", isOn: $accentGlow)
                .tint(lime)

            Toggle("Compact layout", isOn: $compactMode)
                .tint(lime)

            actionCard("Reset console", detail: "Clear the command output") {
                command = ""
                output = "SYSTEM RESET."
            }

            actionCard("Return to dashboard", detail: "Open the main screen") {
                selection = .dashboard
            }
        }
        .panel()
    }

    private var about: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("ABOUT CART3R.JAILBREAK").sectionLabel(lime)

            infoRow("VERSION", value: appVersion)
            infoRow("PLATFORM", value: "iOS / iPadOS")
            infoRow("FRAMEWORK", value: "SwiftUI")
            infoRow("PURPOSE", value: "Jailbreak Companion")

            notice(
                "PROJECT",
                "CART3R.JAILBREAK is an independent device-information and jailbreak companion project."
            )
        }
        .panel()
    }

    private func statCard(
        _ title: String,
        value: String,
        symbol: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: symbol)
                .foregroundStyle(lime)

            Text(title)
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(.gray)

            Text(value)
                .font(.system(.caption, design: .monospaced, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .panel()
    }

    private func infoCard(
        _ title: String,
        value: String,
        symbol: String,
        detail: String
    ) -> some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.title2)
                .foregroundStyle(lime)
                .frame(width: 36)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.system(.caption, design: .monospaced, weight: .bold))
                    .foregroundStyle(lime)

                Text(value)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }

            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .panel()
    }

    private func infoRow(_ title: String, value: String) -> some View {
        HStack {
            Text(title)
                .font(.system(.caption, design: .monospaced))
                .foregroundStyle(.gray)

            Spacer()

            Text(value)
                .font(.system(.caption, design: .monospaced, weight: .bold))
                .foregroundStyle(lime)
        }
    }

    private func notice(_ title: String, _ detail: String) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Label(title, systemImage: "info.circle.fill")
                .font(.system(.caption, design: .monospaced, weight: .bold))
                .foregroundStyle(lime)

            Text(detail)
                .font(.subheadline)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .panel()
    }

    private func catalogItem(
        _ title: String,
        detail: String,
        symbol: String
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: symbol)
                .foregroundStyle(lime)
                .font(.title2)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }

            Spacer()
        }
        .panel()
    }

    private func quickButton(
        _ title: String,
        symbol: String,
        target: CenterSection
    ) -> some View {
        Button {
            selection = target
        } label: {
            Label(title, systemImage: symbol)
                .font(.system(.subheadline, weight: .semibold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(13)
                .background(Color.white.opacity(0.05))
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }

    private func actionCard(
        _ title: String,
        detail: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.system(.subheadline, design: .monospaced, weight: .bold))
                        .foregroundStyle(lime)

                    Text(detail)
                        .font(.caption)
                        .foregroundStyle(.gray)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(lime)
            }
            .padding(14)
            .background(Color.white.opacity(0.045))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(lime.opacity(0.28))
            )
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    private func runCommand() {
        let value = command.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        switch value {
        case "/help":
            output = "COMMANDS: /menu /device /compat /status /diagnostics /about"

        case "/menu":
            selection = .dashboard
            output = "COMMAND CENTER OPEN."

        case "/device":
            selection = .device
            output = "DEVICE INTELLIGENCE OPEN."

        case "/compat":
            selection = .compatibility
            output = "COMPATIBILITY CENTER OPEN."

        case "/status":
            selection = .status
            output = "JAILBREAK STATUS: NOT VERIFIED."

        case "/diagnostics":
            selection = .diagnostics
            output = "DIAGNOSTICS OPEN."

        case "/about":
            selection = .about
            output = "CART3R.JAILBREAK V\(appVersion)"

        case "/reset":
            command = ""
            output = "CONSOLE RESET."

        default:
            output = "UNKNOWN COMMAND. TYPE /help."
        }
    }
}

private extension View {
    func panel() -> some View {
        padding(15)
            .background(Color(red: 0.035, green: 0.075, blue: 0.04))
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(
                        Color(red: 0.55, green: 0.9, blue: 0.12).opacity(0.42),
                        lineWidth: 1
                    )
            )
            .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    func sectionLabel(_ color: Color) -> some View {
        font(.system(.caption, design: .monospaced, weight: .bold))
            .tracking(2)
            .foregroundStyle(color)
    }
}
