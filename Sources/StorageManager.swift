import Foundation

final class StorageManager: ObservableObject {
    @Published var history: [AnalysisResult] = []
    private let key = "remember_who_u_r_history_v1"

    init() { load() }

    func save(_ result: AnalysisResult) {
        history.insert(result, at: 0)
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    func delete(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([AnalysisResult].self, from: data) else {
            return
        }
        history = decoded
    }
}