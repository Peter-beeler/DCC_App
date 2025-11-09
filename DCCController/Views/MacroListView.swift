import SwiftUI

struct MacroListView: View {

    // Mock data for macros
    @State private var macros: [Macro] = [
        Macro(name: "Morning Yard Shunting", commands: []),
        Macro(name: "Evening Express Run", commands: [])
    ]

    @State private var showingMacroEditor = false

    var body: some View {
        List {
            ForEach(macros) { macro in
                NavigationLink(destination: MacroEditorView(macro: macro)) {
                    Text(macro.name)
                }
            }
        }
        .navigationTitle("Macros")
        .toolbar {
            Button(action: {
                showingMacroEditor = true
            }) {
                Image(systemName: "plus")
            }
        }
        .sheet(isPresented: $showingMacroEditor) {
            // Present the MacroEditorView for a new macro
            MacroEditorView(macro: Macro(name: "New Macro", commands: []))
        }
    }
}

struct MacroListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            MacroListView()
        }
        .preferredColorScheme(.dark)
    }
}
