import Foundation

struct APODEntry: Decodable, Identifiable {
    let id: Int
    let title: String
    let date: String
    let explanation: String
    let mediaType: String
    let pageURL: URL?
    let imageURL: URL?

    var formattedDate: String {
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        inputFormatter.locale = Locale(identifier: "en_US_POSIX")

        guard let parsedDate = inputFormatter.date(from: date) else {
            return date
        }

        let outputFormatter = DateFormatter()
        outputFormatter.locale = Locale(identifier: "uk_UA")
        outputFormatter.dateFormat = "d-MM"

        return outputFormatter.string(from: parsedDate)
    }
    
    enum CodingKeys: String, CodingKey {
        case id = "post_id"
        case title, date, explanation
        case mediaType = "media_type"
        case pageURL = "permalink"
        case imageURL = "hdurl"
    }
}
