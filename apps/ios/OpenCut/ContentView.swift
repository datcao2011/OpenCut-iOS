import SwiftUI

/// Placeholder home screen. The real editor arrives with the OpenCut rewrite;
/// for now this confirms the app builds and runs on device.
struct ContentView: View {
    private let platforms: [Platform] = [
        Platform(symbol: "globe", name: "Web", detail: "opencut.app", status: .available),
        Platform(symbol: "macbook", name: "Desktop", detail: "GPUI, early days", status: .inProgress),
        Platform(symbol: "iphone", name: "iOS", detail: "You are here", status: .inProgress),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    BrandMark()
                        .frame(width: 132, height: 132)
                        .padding(.top, 24)

                    VStack(spacing: 8) {
                        Text("OpenCut")
                            .font(.system(size: 40, weight: .bold, design: .rounded))

                        Text("A free and open source video editor.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    VStack(spacing: 0) {
                        ForEach(platforms) { platform in
                            PlatformRow(platform: platform)
                            if platform.id != platforms.last?.id {
                                Divider().padding(.leading, 56)
                            }
                        }
                    }
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                    Text("Early development — the editor is being rewritten from the ground up. This build just proves the pipeline works.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding()
                .frame(maxWidth: 480)
            }
            .navigationTitle("OpenCut")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct Platform: Identifiable {
    enum Status {
        case available
        case inProgress

        var label: String {
            switch self {
            case .available: "Available"
            case .inProgress: "In progress"
            }
        }

        var tint: Color {
            switch self {
            case .available: .green
            case .inProgress: .orange
            }
        }
    }

    let symbol: String
    let name: String
    let detail: String
    let status: Status

    var id: String { name }
}

private struct PlatformRow: View {
    let platform: Platform

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: platform.symbol)
                .font(.system(size: 22))
                .frame(width: 40, height: 40)
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 10, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(platform.name).font(.headline)
                Text(platform.detail).font(.caption).foregroundStyle(.secondary)
            }

            Spacer()

            Text(platform.status.label)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(platform.status.tint.opacity(0.15), in: Capsule())
                .foregroundStyle(platform.status.tint)
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 14)
    }
}

/// The OpenCut mark, redrawn in SwiftUI: a rounded gradient square with the
/// black rounded-square frame in the middle.
private struct BrandMark: View {
    var body: some View {
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            RoundedRectangle(cornerRadius: side * 0.225, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 0.31, green: 1.0, blue: 1.0),
                            Color(red: 0.97, green: 0.90, blue: 0.57),
                            Color(red: 0.73, green: 0.76, blue: 0.95),
                            Color(red: 1.0, green: 0.74, blue: 0.87),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: side * 0.178, style: .continuous)
                        .fill(Color.black)
                        .frame(width: side * 0.66, height: side * 0.66)
                        .clipShape(Octagon())
                )
                .overlay(
                    RoundedRectangle(cornerRadius: side * 0.02, style: .continuous)
                        .fill(Color(white: 0.92))
                        .frame(width: side * 0.32, height: side * 0.32)
                )
                .shadow(color: .black.opacity(0.18), radius: 18, y: 10)
        }
        .accessibilityLabel("OpenCut logo")
    }
}

/// Octagonal frame, matching the mark in brand/marks/icon.svg.
private struct Octagon: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let cut = rect.width * 0.22
        path.move(to: CGPoint(x: rect.minX + cut, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - cut, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + cut))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - cut))
        path.addLine(to: CGPoint(x: rect.maxX - cut, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX + cut, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - cut))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + cut))
        path.closeSubpath()
        return path
    }
}

#Preview {
    ContentView()
}
