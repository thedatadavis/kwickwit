import Foundation

struct Question: Codable, Identifiable, Hashable {
    var id: UUID = UUID()
    let q: String
    let options: [String]
    let answer: String

    private enum CodingKeys: String, CodingKey {
        case q, options, answer
    }
}

extension Question {
    static func loadQuestions() -> [Question] {
        guard let url = Bundle.main.url(forResource: "questions", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            return []
        }
        do {
            return try JSONDecoder().decode([Question].self, from: data)
        } catch {
            print("Error decoding questions: \(error)")
            return []
        }
    }
}
