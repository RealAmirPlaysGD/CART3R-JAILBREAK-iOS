
import SwiftUI
import UIKit
import Darwin

// MARK: - Device Information

struct DeviceSnapshot {
    let deviceName: String
    let hardwareIdentifier: String
    let iosVersion: String

    static func current() -> DeviceSnapshot {
        var systemInfo = utsname()
        uname(&systemInfo)

        let machineCapacity = MemoryLayout.size(
            ofValue: systemInfo.machine
        )

        let hardware = withUnsafePointer(to: &systemInfo.machine) {
            pointer in
            pointer.withMemoryRebound(
                to: CChar.self,
                capacity: machineCapacity
            ) {
                String(cString: $0)
            }
        }

        return DeviceSnapshot(
            deviceName: UIDevice.current.model,
            hardwareIdentifier: hardware,
            iosVersion: UIDevice.current.systemVersion
        )
    }
}

// MARK: - Compatibility Database

enum CompatibilityResult {
    case supported
    case unsupported
}

struct CompatibilityRecord {
    let hardwareIdentifier: String
    let iosVersion: String
    let result: CompatibilityResult
    let source: String
    let verifiedDate: String
}

enum CompatibilityDatabase {

    // Only add entries after reliable verification.
    static let records: [CompatibilityRecord] = []

    static func lookup(
        hardware: String,
        iosVersion: String
    ) -> CompatibilityRecord? {
        records.first {
            $0.hardwareIdentifier == hardware &&
            $0.iosVersion == iosVersion
        }
    }
}

// MARK: - Compatibility Interface

struct CompatibilityView: View {

    @State private var device = DeviceSnapshot.current()

    private let lime = Color(
        red: 0.65,
        green: 1.0,
        blue: 0.1
    )

    private var record: CompatibilityRecord? {
        CompatibilityDatabase.lookup(
            hardware: device.hardwareIdentifier,
            iosVersion: device.iosVersion
        )
    }

    private var statusText: String {
        guard let record else {
            return "NOT VERIFIED"
        }

        switch record.result {
        case .supported:
            return "VERIFIED SUPPORTED"
        case .unsupported:
            return "VERIFIED UNSUPPORTED"
        }
    }

    private var statusColor: Color {
        guard let record else {
            return .orange
        }

        switch record.result {
        case .supported:
            return lime
        case .unsupported:
            return .red
        }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    header

                    statusPanel

                    devicePanel

                    databasePanel

                    refreshButton

                    Text(
                        "Compatibility information is not a guarantee " +
                        "that a jailbreak will work. Always check the " +
                        "official documentation of the relevant project."
                    )
                    .font(.system(size: 11))
                    .foregroundStyle(.gray)
                    .padding(.top, 5)
                }
                .padding(20)
            }
        }
        .navigationTitle("Compatibility")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("CART3R INTELLIGENCE")
                .font(.system(size: 11, weight: .bold))
                .tracking(3)
                .foregroundStyle(lime)

            Text("Compatibility Engine")
                .font(.system(size: 27, weight: .black))
                .foregroundStyle(.white)

            Text("Device and firmware verification")
                .foregroundStyle(.gray)
                .font(.system(size: 13))
        }
    }

    private var statusPanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("COMPATIBILITY STATUS")
                .font(.system(size: 11, weight: .bold))
                .tracking(2)
                .foregroundStyle(.gray)

            Text(statusText)
                .font(.system(size: 22, weight: .black))
                .foregroundStyle(statusColor)

            Text(
                record == nil
                ? "No verified compatibility record matches this exact device and iOS version."
                : "A matching compatibility record was found in the local database."
            )
            .font(.system(size: 13))
            .foregroundStyle(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(18)
        .background(Color.green.opacity(0.07))
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(statusColor.opacity(0.6), lineWidth: 1)
        }
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var devicePanel: some View {
        VStack(alignment: .leading, spacing: 15) {
            panelTitle("DETECTED DEVICE")

            detailRow("Device family", device.deviceName)
            detailRow("Hardware ID", device.hardwareIdentifier)
            detailRow("iOS version", device.iosVersion)
        }
        .padding(18)
        .background(Color.white.opacity(0.04))
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .overlay {
            RoundedRectangle(cornerRadius: 15)
                .stroke(lime.opacity(0.3), lineWidth: 1)
        }
    }

    private var databasePanel: some View {
        VStack(alignment: .leading, spacing: 12) {
            panelTitle("DATABASE INFORMATION")

            detailRow(
                "Matching record",
                record == nil ? "None" : "Found"
            )

            if let record {
                detailRow("Source", record.source)
                detailRow("Verified", record.verifiedDate)
            } else {
                Text(
                    "The database currently contains no verified " +
                    "record for this device and firmware combination."
                )
                .font(.system(size: 13))
                .foregroundStyle(.gray)
            }
        }
        .padding(18)
        .background(Color.white.opacity(0.04))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    private var refreshButton: some View {
        Button {
            device = DeviceSnapshot.current()
        } label: {
            Label(
                "Refresh Device Information",
                systemImage: "arrow.clockwise"
            )
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.black)
            .frame(maxWidth: .infinity)
            .padding(16)
            .background(lime)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private func panelTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 11, weight: .bold))
            .tracking(2)
            .foregroundStyle(lime)
    }

    private func detailRow(
        _ title: String,
        _ value: String
    ) -> some View {
        HStack(alignment: .top) {
            Text(title)
                .foregroundStyle(.gray)

            Spacer()

            Text(value)
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .multilineTextAlignment(.trailing)
        }
        .font(.system(size: 13))
    }
}
