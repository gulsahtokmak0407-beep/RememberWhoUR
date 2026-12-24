import UIKit

enum AnalysisService {
    static func analyze(image: UIImage, languageName: String, apiKey: String) async throws -> AnalysisResult {
        let trimmedKey = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedKey.isEmpty else {
            throw URLError(.userAuthenticationRequired)
        }
        guard let imageData = image.jpegData(compressionQuality: 0.75) else {
            throw URLError(.cannotDecodeContentData)
        }
        let base64 = imageData.base64EncodedString()
        let urlString = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=\(trimmedKey)"
        guard let url = URL(string: urlString) else { throw URLError(.badURL) }

        let prompt = """
        You are a calm, objective, luxury aesthetic analyst. Analyze the face in the image.
        Return ONLY valid JSON with no markdown, no code fences, no extra text.
        Scores must be between 1.0 and 10.0 (one decimal place).
        All items in the "advice" array MUST be written strictly in \(languageName).
        Provide 4 to 5 concise, actionable, respectful improvement tips (skincare, lighting, grooming, posture, styling).
        JSON format:
        {
          "overall": 7.5,
          "facialLines": 7.6,
          "symmetry": 8.0,
          "jawline": 7.1,
          "skin": 6.9,
          "proportion": 7.8,
          "advice": ["tip 1", "tip 2", "tip 3", "tip 4"]
        }
        """

        let body: [String: Any] = [
            "contents": [[
                "parts": [
                    ["text": prompt],
                    ["inline_data": ["mime_type": "image/jpeg", "data": base64]]
                ]
            ]],
            "generationConfig": [
                "response_mime_type": "application/json",
                "temperature": 0.4
            ]
        ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
        guard let candidates = json?["candidates"] as? [[String: Any]],
              let content = candidates.first?["content"] as? [String: Any],
              let parts = content["parts"] as? [[String: Any]],
              let rawText = parts.first?["text"] as? String else {
            throw URLError(.cannotParseResponse)
        }

        let cleanedText = rawText
            .replacingOccurrences(of: "```json", with: "")
            .replacingOccurrences(of: "```", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard let cleanData = cleanedText.data(using: .utf8) else {
            throw URLError(.cannotParseResponse)
        }

        struct RawResult: Decodable {
            let overall: Double
            let facialLines: Double
            let symmetry: Double
            let jawline: Double
            let skin: Double
            let proportion: Double
            let advice: [String]
        }

        let raw = try JSONDecoder().decode(RawResult.self, from: cleanData)
        return AnalysisResult(
            overall: raw.overall,
            facialLines: raw.facialLines,
            symmetry: raw.symmetry,
            jawline: raw.jawline,
            skin: raw.skin,
            proportion: raw.proportion,
            advice: raw.advice
        )
    }
}