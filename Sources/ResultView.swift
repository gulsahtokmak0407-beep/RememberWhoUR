import SwiftUI

struct ResultView: View {
    @EnvironmentObject var lang: LanguageManager
    let result: AnalysisResult
    let onReset: () -> Void
    @State private var showShare = false

    var body: some View {
        GeometryReader { geo in
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Stage 1: Full Screen Overall Score
                    VStack {
                        Spacer()
                        Text(String(format: "%.1f / 10", result.overall))
                            .font(.custom("Didot", size: 64))
                            .foregroundColor(.white)
                        Spacer()
                        Text(lang.strings.scrollDetails)
                            .font(.custom("Didot", size: 13))
                            .tracking(2)
                            .foregroundColor(.white.opacity(0.45))
                            .padding(.bottom, 40)
                    }
                    .frame(minHeight: geo.size.height * 0.92)

                    // Stage 2: Category Scores
                    VStack(spacing: 28) {
                        scoreRow(label: lang.strings.facialLines, value: result.facialLines)
                        scoreRow(label: lang.strings.symmetry, value: result.symmetry)
                        scoreRow(label: lang.strings.jawline, value: result.jawline)
                        scoreRow(label: lang.strings.skin, value: result.skin)
                        scoreRow(label: lang.strings.proportion, value: result.proportion)
                    }
                    .padding(.horizontal, 32)
                    .padding(.vertical, 60)

                    Divider()
                        .background(Color.white.opacity(0.15))
                        .padding(.horizontal, 32)

                    // Stage 3: Free Advice
                    VStack(alignment: .leading, spacing: 20) {
                        Text(lang.strings.adviceTitle)
                            .font(.custom("Didot", size: 16))
                            .tracking(4)
                            .foregroundColor(.white)

                        ForEach(Array(result.advice.enumerated()), id: \.offset) { idx, tip in
                            HStack(alignment: .top, spacing: 14) {
                                Text("\(idx + 1).")
                                    .font(.custom("Didot", size: 15))
                                    .foregroundColor(.white.opacity(0.5))
                                Text(tip)
                                    .font(.custom("Didot", size: 15))
                                    .foregroundColor(.white.opacity(0.9))
                                    .lineSpacing(4)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 56)

                    // Bottom Actions
                    VStack(spacing: 12) {
                        Button(action: {
                            UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 1.0)
                            showShare = true
                        }) {
                            Text(lang.strings.shareCard)
                                .font(.custom("Didot", size: 14))
                                .tracking(3)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(Color.white)
                        }

                        Button(action: {
                            UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 0.9)
                            onReset()
                        }) {
                            Text(lang.strings.newAnalysis)
                                .font(.custom("Didot", size: 14))
                                .tracking(3)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .overlay(Rectangle().stroke(Color.white.opacity(0.4), lineWidth: 1))
                        }
                    }
                    .padding(.horizontal, 32)
                    .padding(.bottom, 50)
                }
            }
        }
        .sheet(isPresented: $showShare) {
            ShareCardView(result: result)
        }
    }

    private func scoreRow(label: String, value: Double) -> some View {
        VStack(spacing: 10) {
            HStack {
                Text(label)
                    .font(.custom("Didot", size: 13))
                    .tracking(2.5)
                    .foregroundColor(.white.opacity(0.75))
                Spacer()
                Text(String(format: "%.1f", value))
                    .font(.custom("Didot", size: 22))
                    .foregroundColor(.white)
            }
            GeometryReader { barGeo in
                ZStack(alignment: .leading) {
                    Rectangle().fill(Color.white.opacity(0.12)).frame(height: 1)
                    Rectangle()
                        .fill(Color.white)
                        .frame(width: barGeo.size.width * CGFloat(min(max(value / 10.0, 0), 1)), height: 1)
                }
            }
            .frame(height: 1)
        }
    }
}