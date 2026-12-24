import SwiftUI

struct ShareCardView: View {
    @EnvironmentObject var lang: LanguageManager
    @Environment(\.dismiss) var dismiss
    let result: AnalysisResult
    @State private var renderedImage: UIImage?
    @State private var showActivity = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 24) {
                HStack {
                    Spacer()
                    Button(action: {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        dismiss()
                    }) {
                        Text(lang.strings.close)
                            .font(.custom("Didot", size: 13))
                            .tracking(2)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

                cardContent
                    .scaleEffect(0.88)
                    .overlay(Rectangle().stroke(Color.white.opacity(0.2), lineWidth: 1))

                Button(action: renderAndShare) {
                    Text(lang.strings.saveImage)
                        .font(.custom("Didot", size: 14))
                        .tracking(3)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.white)
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 24)
            }
        }
        .sheet(isPresented: $showActivity) {
            if let img = renderedImage {
                ActivityView(items: [img])
            }
        }
    }

    private var cardContent: some View {
        VStack(spacing: 28) {
            Text("REMEMBER WHO U R")
                .font(.custom("Didot", size: 16))
                .tracking(4)
                .foregroundColor(.white)

            Text(String(format: "%.1f / 10", result.overall))
                .font(.custom("Didot", size: 54))
                .foregroundColor(.white)

            VStack(spacing: 12) {
                miniRow(lang.strings.proportion, result.proportion)
                miniRow(lang.strings.symmetry, result.symmetry)
                miniRow(lang.strings.jawline, result.jawline)
                miniRow(lang.strings.skin, result.skin)
                miniRow(lang.strings.facialLines, result.facialLines)
            }
            .padding(.horizontal, 28)

            Text(result.date.formatted(date: .abbreviated, time: .omitted).uppercased())
                .font(.custom("Didot", size: 11))
                .tracking(3)
                .foregroundColor(.white.opacity(0.4))
        }
        .frame(width: 320, height: 480)
        .background(Color.black)
    }

    private func miniRow(_ label: String, _ val: Double) -> some View {
        HStack {
            Text(label)
                .font(.custom("Didot", size: 11))
                .tracking(2)
                .foregroundColor(.white.opacity(0.65))
            Spacer()
            Text(String(format: "%.1f", val))
                .font(.custom("Didot", size: 14))
                .foregroundColor(.white)
        }
    }

    @MainActor
    private func renderAndShare() {
        UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 1.0)
        let renderer = ImageRenderer(content: cardContent)
        renderer.scale = 3.0
        if let uiImage = renderer.uiImage {
            renderedImage = uiImage
            showActivity = true
        }
    }
}

struct ActivityView: UIViewControllerRepresentable {
    let items: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}