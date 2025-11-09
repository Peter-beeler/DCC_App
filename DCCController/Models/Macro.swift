import Foundation

struct Macro: Identifiable {
    let id = UUID()
    var name: String
    var commands: [MacroCommand]
}

struct MacroCommand: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let iconName: String
}
