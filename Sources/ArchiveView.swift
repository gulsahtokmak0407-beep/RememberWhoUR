import SwiftUI

struct ArchiveView: View {
    @EnvironmentObject var storage: StorageManager
    @EnvironmentObject var lang: LanguageManager
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    Text(lang.strings.archive)
                        .font(.custom("Didot", size: 16))
                        .tracking(4)
                        .foregroundColor(.white)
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
                .padding(24)

                Divider().background(Color.white.opacity(0.12))

                if storage.history.isEmpty {
                    Spacer()
                    Text(lang.strings.noArchive)
                        .font(.custom("Didot", size: 14))
                        .foregroundColor(.white.opacity(0.45))
                    Spacer()
                } else {
                    List {
                        ForEach(storage.history) { item in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(item.date.formatted(date: .abbreviated, time: .shortened))
                                        .font(.custom("Didot", size: 12))
                                        .foregroundColor(.gray)
                                    Text("\(lang.strings.proportion) \(String(format: "%.1f", item.proportion))  ·  \(lang.strings.symmetry) \(String(format: "%.1f", item.symmetry))")
                                        .font(.custom("Didot", size: 12))
                                        .foregroundColor(.white.opacity(0.6))
                                }
                                Spacer()
                                Text(String(format: "%.1f", item.overall))
                                    .font(.custom("Didot", size: 24))
                                    .foregroundColor(.white)
                            }
                            .padding(.vertical, 8)
                            .listRowBackground(Color.black)
                        }
                        .onDelete { offsets in
                            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                            storage.delete(at: offsets)
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                }
            }
        }
    }
}