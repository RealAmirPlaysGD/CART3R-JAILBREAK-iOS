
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

// MARK: - Navigation Sections

enum CenterSection: String, CaseIterable, Identifiable, Hashable {
    case dashboard = "Dashboard"
    case device = "Device Intelligence"
    case compatibility = "Compatibility"
    case jailbreak = "Jailbreak Status"
    case packages = "Package Center"
    case tweaks = "Tweak Catalog"
    case diagnostics = "Diagnostics"
    case settings = "Settings"
    case about = "About"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .dashboard: return "square.grid.2x2"
        case .device: return "iphone"
        case .compatibility: return "checkmark.shield"
        case .jailbreak: return "lock.shield"
        case .packages: return "shippingbox"
        case .tweaks: return "slider.horizontal.3"
        case .diagnostics: return "waveform.path"
        case .settings: return "gearshape"
        case .about: return "info.circle"
        }
    }
}

// MARK: - Main Command Center

struct CommandCenterView: View {

    @State private var navigationPath: [CenterSection] = []
    @State private var menuOpen = false

    private let lime = Color(
        red: 0.65,
        green: 1.0,
        blue: 0.1
    )

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .leading) {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        header

                        VStack(alignment: .leading, spacing: 8) {
                            Text("COMMAND CENTER")
                                .font(.system(size: 11, weight: .bold))
                                .tracking(3)
                                .foregroundStyle(lime)

                            Text("Welcome back.")
                                .font(.system(size: 30, weight: .black))
                                .foregroundStyle(.white)

                            Text("Your CART3R control interface.")
                                .font(.system(size: 14))
                                .foregroundStyle(.gray)
                        }

                        systemOverview

                        VStack(alignment: .leading, spacing: 12) {
                            sectionHeading("QUICK ACCESS")

                            quickButton(.device)
                            quickButton(.compatibility)
                            quickButton(.jailbreak)
                            quickButton(.diagnostics)
                        }

                        VStack(alignment: .leading, spacing: 12) {
                            sectionHeading("ALL SYSTEMS")

                            ForEach(CenterSection.allCases) { section in
                                navigationButton(section)
                            }
                        }

                        Text("CART3R.JAILBREAK V2.2")
                            .font(.system(size: 10, weight: .bold))
                            .tracking(3)
                            .foregroundStyle(.gray)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 15)
                    }
                    .padding(20)
                }

                if menuOpen {
                    Color.black.opacity(0.8)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation {
                                menuOpen = false
                            }
                        }

                    sideMenu
                        .transition(.move(edge: .leading))
                        .zIndex(2)
                }
            }
            .toolbar(.hidden, for: .navigationBar)

            // IMPORTANT: CompatibilityView is connected here.
            .navigationDestination(for: CenterSection.self) { section in
                if section == .compatibility {
                    CompatibilityView()
                } else {
                    SectionDetailView(section: section)
                }
            }
        }
        .tint(lime)
    }

    // MARK: Header

    private var header: some View {
        HStack(spacing: 12) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    menuOpen.toggle()
                }
            } label: {
                Image(systemName: "line.3.horizontal")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(lime)
                    .frame(width: 46, height: 46)
                    .background(Color.green.opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            VStack(alignment: .leading, spacing: 3) {
                Text("CART3R")
                    .font(.system(size: 21, weight: .black))
                    .tracking(2)
                    .foregroundStyle(.white)

                Text("JAILBREAK")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(4)
                    .foregroundStyle(lime)
            }

            Spacer()

            Circle()
                .fill(lime)
                .frame(width: 8, height: 8)

            Text("ONLINE")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(lime)
        }
    }

    // MARK: System Overview

    private var systemOverview: some View {
        VStack(alignment: .leading, spacing: 15) {
            sectionHeading("SYSTEM OVERVIEW")

            Divider()
                .overlay(Color.green.opacity(0.3))

            statusRow("Interface", "Operational")
            statusRow("Navigation", "V2.2")
            statusRow("Compatibility", "Engine connected")
            statusRow("Jailbreak state", "Not verified")
            statusRow("App version", appVersion)
        }
        .padding(18)
        .background(Color(red: 0.035, green: 0.07, blue: 0.035))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(lime.opacity(0.45), lineWidth: 1)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func statusRow(
        _ title: String,
        _ value: String
    ) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.gray)

            Spacer()

            Text(value)
                .foregroundStyle(.white)
                .fontWeight(.semibold)
        }
        .font(.system(size: 13))
    }

    // MARK: Navigation Buttons

    private func navigationButton(
        _ section: CenterSection
    ) -> some View {
        Button {
            openSection(section)
        } label: {
            HStack(spacing: 14) {
                Image(systemName: section.symbol)
                    .foregroundStyle(lime)
                    .frame(width: 25)

                Text(section.rawValue)
                    .foregroundStyle(.white)
                    .fontWeight(.semibold)

                Spacer()

                Image(systemName: "arrow.up.right")
                    .foregroundStyle(.gray)
            }
            .padding(15)
            .background(Color.white.opacity(0.045))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.green.opacity(0.25), lineWidth: 1)
            }
        }
        .buttonStyle(.plain)
    }

    private func quickButton(
        _ section: CenterSection
    ) -> some View {
        navigationButton(section)
    }

    private func sectionHeading(
        _ title: String
    ) -> some View {
        Text(title)
            .font(.system(size: 11, weight: .bold))
            .tracking(2)
            .foregroundStyle(lime)
    }

    // MARK: Slide-out Menu

    private var sideMenu: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("NAVIGATION")
                    .font(.system(size: 13, weight: .black))
                    .tracking(3)
                    .foregroundStyle(lime)

                Spacer()

                Button {
                    withAnimation {
                        menuOpen = false
                    }
                } label: {
                    Image(systemName: "xmark")
                        .foregroundStyle(.white)
                        .padding(10)
                }
            }
            .padding(.bottom, 22)

            ForEach(CenterSection.allCases) { section in
                Button {
                    openSection(section)
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: section.symbol)
                            .frame(width: 23)

                        Text(section.rawValue)
                            .font(.system(size: 14, weight: .semibold))

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 10))
                            .foregroundStyle(.gray)
                    }
                    .foregroundStyle(.white)
                    .padding(15)
                    .background(Color.green.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
                .padding(.bottom, 7)
            }

            Spacer()

            Text("CART3R.JAILBREAK")
                .font(.system(size: 10, weight: .bold))
                .tracking(2)
                .foregroundStyle(.gray)
                .padding(.bottom, 25)
        }
        .padding(20)
        .frame(width: 290)
        .frame(maxHeight: .infinity)
        .background(Color(red: 0.025, green: 0.045, blue: 0.025))
        .overlay(alignment: .trailing) {
            Rectangle()
                .fill(lime.opacity(0.5))
                .frame(width: 1)
        }
        .ignoresSafeArea()
    }

    private func openSection(_ section: CenterSection) {
        menuOpen = false
        navigationPath.append(section)
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?[
            "CFBundleShortVersionString"
        ] as? String ?? "2.2"
    }
}

// MARK: - Section Screens

struct SectionDetailView: View {

    let section: CenterSection

    @State private var glowEnabled = true
    @State private var compactMode = false

    private let lime = Color(
        red: 0.65,
        green: 1.0,
        blue: 0.1
    )

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(spacing: 12) {
                        Image(systemName: section.symbol)
                            .font(.system(size: 25))
                            .foregroundStyle(lime)

                        Text(section.rawValue.uppercased())
                            .font(.system(size: 19, weight: .black))
                            .tracking(1)
                            .foregroundStyle(.white)
                    }

                    sectionContent
                }
                .padding(20)
            }
        }
        .navigationTitle(section.rawValue)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    @ViewBuilder
    private var sectionContent: some View {
        switch section {

        case .dashboard:
            infoPanel(
                "Dashboard",
                "CART3R.JAILBREAK command center."
            )

        case .device:
            deviceInformation

        case .compatibility:
            infoPanel(
                "Compatibility",
                "Open the Compatibility section from the main navigation."
            )

        case .jailbreak:
            infoPanel(
                "Jailbreak Status",
                """
                STATUS NOT VERIFIED

                This app does not perform a jailbreak or guarantee
                detection of every possible jailbreak state.
                """
            )

        case .packages:
            infoPanel(
                "Package Center",
                "Package browsing and organization. This version does not install packages."
            )

        case .tweaks:
            infoPanel(
                "Tweak Catalog",
                "Browse tweak information and compatibility details."
            )

        case .diagnostics:
            diagnosticsPanel

        case .settings:
            settingsPanel

        case .about:
            infoPanel(
                "About CART3R",
                """
                CART3R.JAILBREAK

                Native iOS command center.
                Version: \(appVersion)
                Interface: SwiftUI
                """
            )
        }
    }

    // MARK: Device Information

    private var deviceInformation: some View {
        VStack(spacing: 12) {
            infoPanel("Device", UIDevice.current.model)

            infoPanel(
                "iOS Version",
                UIDevice.current.systemVersion
            )

            infoPanel(
                "Device Family",
                UIDevice.current.userInterfaceIdiom == .phone
                    ? "iPhone"
                    : "Other Apple device"
            )

            infoPanel("App Version", appVersion)
        }
    }

    // MARK: Diagnostics

    private var diagnosticsPanel: some View {
        VStack(alignment: .leading, spacing: 14) {
            infoPanel(
                "Diagnostic Report",
                """
                CART3R.JAILBREAK
                App: \(appVersion)
                iOS: \(UIDevice.current.systemVersion)
                Device: \(UIDevice.current.model)
                """
            )

            Button {
                UIPasteboard.general.string = """
                CART3R.JAILBREAK
                App: \(appVersion)
                iOS: \(UIDevice.current.systemVersion)
                Device: \(UIDevice.current.model)
                """
            } label: {
                Label(
                    "Copy Diagnostic Report",
                    systemImage: "doc.on.doc"
                )
                .fontWeight(.bold)
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .padding(16)
                .background(lime)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }

    // MARK: Settings

    private var settingsPanel: some View {
        VStack(alignment: .leading, spacing: 18) {
            Toggle(
                "Neon Interface Glow",
                isOn: $glowEnabled
            )
            .tint(lime)
            .foregroundStyle(.white)

            Toggle(
                "Compact Layout",
                isOn: $compactMode
            )
            .tint(lime)
            .foregroundStyle(.white)

            infoPanel(
                "Preferences",
                "Local interface preferences."
            )
        }
    }

    // MARK: Reusable Panel

    private func infoPanel(
        _ title: String,
        _ message: String
    ) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundStyle(lime)

            Text(message)
                .font(.system(size: 14))
                .foregroundStyle(.white)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(17)
        .background(
            Color(red: 0.035, green: 0.07, blue: 0.035)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 14)
                .stroke(lime.opacity(0.4), lineWidth: 1)
        }
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?[
            "CFBundleShortVersionString"
        ] as? String ?? "2.2"
    }
}
