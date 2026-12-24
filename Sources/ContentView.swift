import SwiftUI
import PhotosUI

struct ContentView: View {
    @EnvironmentObject var lang: LanguageManager
    @EnvironmentObject var storage: StorageManager
    @AppStorage("gemini_api_key") private var apiKey: String = ""

    @State private var selectedItem: PhotosPickerItem?
    @State private var selectedImage: UIImage?
    @State private var isAnalyzing = false
    @State private var result: AnalysisResult?
    @State private var errorMessage: String?
    @State private var showArchive = false
    @State private var showSettings = false
    @State private var showLanguages = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let result = result {
                ResultView(result: result) {
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    self.result = nil
                    self.selectedImage = nil
                }
            } else {
                mainScreen
            }
        }
        .environment(\.layoutDirection, lang.isRTL ? .rightToLeft : .leftToRight)
        .sheet(isPresented: $showArchive) { ArchiveView() }
        .sheet(isPresented: $showSettings) { apiKeySheet }
        .sheet(isPresented: $showLanguages) { languageSheet }
        .onChange(of: selectedItem) { newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self),
                   let img = UIImage(data: data) {
                    await MainActor.run {
                        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        selectedImage = img
                        errorMessage = nil
                    }
                }
            }
        }
    }

    private var mainScreen: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: {
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    showArchive = true
                }) {
                    Text(lang.strings.archive)
                        .font(.custom("Didot", size: 12))
                        .tracking(2)
                        .foregroundColor(.white.opacity(0.75))
                }
                Spacer()
                Button(action: {
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    showLanguages = true
                }) {
                    Text(lang.currentCode.uppercased())
                        .font(.custom("Didot", size: 12))
                        .tracking(2)
                        .foregroundColor(.white.opacity(0.75))
                }
                Button(action: {
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                    showSettings = true
                }) {
                    Image(systemName: "key")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.65))
                        .padding(.leading, 14)
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 16)

            Spacer()

            VStack(spacing: 10) {
                Text("REMEMBER WHO U R")
                    .font(.custom("Didot", size: 22))
                    .tracking(4)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                Text(lang.strings.subtitle)
                    .font(.custom("Didot", size: 11))
                    .tracking(3)
                    .foregroundColor(.gray)
            }
            .padding(.bottom, 32)

            if let img = selectedImage {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 240, height: 300)
                    .clipped()
                    .overlay(Rectangle().stroke(Color.white.opacity(0.25), lineWidth: 1))
                    .padding(.bottom, 20)
            } else {
                Rectangle()
                    .fill(Color.white.opacity(0.03))
                    .frame(width: 240, height: 300)
                    .overlay(Rectangle().stroke(Color.white.opacity(0.2), lineWidth: 1))
                    .overlay(
                        Image(systemName: "person.crop.rectangle")
                            .font(.system(size: 36, weight: .ultraLight))
                            .foregroundColor(.white.opacity(0.3))
                    )
                    .padding(.bottom, 20)
            }

            Text(lang.strings.photoGuide)
                .font(.custom("Didot", size: 13))
                .foregroundColor(.white.opacity(0.55))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .padding(.bottom, 24)

            if let err = errorMessage {
                Text(err)
                    .font(.custom("Didot", size: 12))
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
                    .padding(.bottom, 12)
            }

            Spacer()

            VStack(spacing: 12) {
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Text(lang.strings.selectPhoto)
                        .font(.custom("Didot", size: 14))
                        .tracking(3)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .overlay(Rectangle().stroke(Color.white.opacity(0.5), lineWidth: 1))
                }

                if selectedImage != nil {
                    Button(action: runAnalysis) {
                        Text(isAnalyzing ? lang.strings.analyzing : lang.strings.analyze)
                            .font(.custom("Didot", size: 14))
                            .tracking(3)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(Color.white)
                    }
                    .disabled(isAnalyzing)
                }
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 32)
        }
    }

    private func triggerHeavyPulse() {
        let heavy = UIImpactFeedbackGenerator(style: .heavy)
        heavy.prepare()
        heavy.impactOccurred(intensity: 1.0)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) {
            UIImpactFeedbackGenerator(style: .rigid).impactOccurred(intensity: 1.0)
        }
    }

    private func triggerSuccessBurst() {
        let notif = UINotificationFeedbackGenerator()
        notif.prepare()
        notif.notificationOccurred(.success)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.16) {
            UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 1.0)
        }
    }

    private func runAnalysis() {
        guard let image = selectedImage else { return }
        if apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
            showSettings = true
            return
        }
        triggerHeavyPulse()
        isAnalyzing = true
        errorMessage = nil
        Task {
            do {
                let res = try await AnalysisService.analyze(
                    image: image,
                    languageName: lang.currentLanguageName,
                    apiKey: apiKey
                )
                await MainActor.run {
                    triggerSuccessBurst()
                    storage.save(res)
                    result = res
                    isAnalyzing = false
                }
            } catch {
                await MainActor.run {
                    UINotificationFeedbackGenerator().notificationOccurred(.error)
                    errorMessage = lang.strings.apiError
                    isAnalyzing = false
                }
            }
        }
    }

    private var apiKeySheet: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 24) {
                Text(lang.strings.apiKeyTitle)
                    .font(.custom("Didot", size: 18))
                    .tracking(3)
                    .foregroundColor(.white)

                TextField(lang.strings.apiKeyPlaceholder, text: $apiKey)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding()
                    .foregroundColor(.white)
                    .overlay(Rectangle().stroke(Color.white.opacity(0.3), lineWidth: 1))

                Button(action: {
                    UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 1.0)
                    showSettings = false
                }) {
                    Text(lang.strings.save)
                        .font(.custom("Didot", size: 14))
                        .tracking(3)
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.white)
                }
            }
            .padding(28)
        }
    }

    private var languageSheet: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack {
                HStack {
                    Text(lang.strings.language)
                        .font(.custom("Didot", size: 16))
                        .tracking(3)
                        .foregroundColor(.white)
                    Spacer()
                    Button(lang.strings.close) {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        showLanguages = false
                    }
                    .font(.custom("Didot", size: 13))
                    .foregroundColor(.gray)
                }
                .padding()

                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(LanguageManager.supportedLanguages, id: \.code) { item in
                            Button(action: {
                                UIImpactFeedbackGenerator(style: .heavy).impactOccurred(intensity: 0.9)
                                lang.currentCode = item.code
                                showLanguages = false
                            }) {
                                HStack {
                                    Text(item.name)
                                        .font(.custom("Didot", size: 16))
                                        .foregroundColor(.white)
                                    Spacer()
                                    if lang.currentCode == item.code {
                                        Text("—").foregroundColor(.white)
                                    }
                                }
                                .padding(.vertical, 14)
                                .padding(.horizontal, 20)
                            }
                            Divider().background(Color.white.opacity(0.1))
                        }
                    }
                }
            }
        }
    }
}