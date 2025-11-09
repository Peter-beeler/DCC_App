import Foundation

struct Locomotive: Identifiable {
    let id = UUID()
    let name: String
    let address: Int
    let imageUrl: String
    let speed: Int
    let maxSpeed: Int
    let lastUsed: String
    var isFavorite: Bool
}
