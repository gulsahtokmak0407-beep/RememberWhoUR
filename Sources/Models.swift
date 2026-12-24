import Foundation

struct AnalysisResult: Codable, Identifiable {
    let id: UUID
    let date: Date
    let overall: Double
    let facialLines: Double
    let symmetry: Double
    let jawline: Double
    let skin: Double
    let proportion: Double
    let advice: [String]

    init(
        id: UUID = UUID(),
        date: Date = Date(),
        overall: Double,
        facialLines: Double,
        symmetry: Double,
        jawline: Double,
        skin: Double,
        proportion: Double,
        advice: [String]
    ) {
        self.id = id
        self.date = date
        self.overall = overall
        self.facialLines = facialLines
        self.symmetry = symmetry
        self.jawline = jawline
        self.skin = skin
        self.proportion = proportion
        self.advice = advice
    }
}