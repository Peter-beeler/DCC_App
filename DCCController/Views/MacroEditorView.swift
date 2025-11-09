import SwiftUI

struct MacroEditorView: View {

    @State var macro: Macro

    var body: some View {
        NavigationView {
            ZStack {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack {
                    // Macro Name
                    VStack(alignment: .leading) {
                        Text("Macro Name")
                            .foregroundColor(.gray)
                        TextField("e.g., Morning Yard Shunting", text: $macro.name)
                            .padding()
                            .background(Color(hex: "#1C1C1E"))
                            .cornerRadius(12)
                    }
                    .padding()

                    // Commands
                    HStack {
                        Text("Commands")
                            .font(.title2)
                            .fontWeight(.bold)
                        Spacer()
                    }
                    .padding(.horizontal)

                    List {
                        ForEach(macro.commands) { command in
                            CommandRow(command: command)
                        }
                        .onMove(perform: moveCommand)
                    }
                    .listStyle(PlainListStyle())

                    // Delete Button
                    Button(action: {}) {
                        HStack {
                            Image(systemName: "trash")
                            Text("Delete Macro")
                        }
                        .foregroundColor(Color(hex: "#FF3B30"))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(hex: "#FF3B30").opacity(0.2))
                        .cornerRadius(12)
                    }
                    .padding()
                }

                // Bottom Toolbar
                VStack {
                    Spacer()
                    HStack {
                        Button("Dry Run") {}
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(hex: "#FFCC00").opacity(0.2))
                            .foregroundColor(Color(hex: "#FFCC00"))
                            .cornerRadius(12)

                        Button("Run") {}
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(hex: "#34C759"))
                            .foregroundColor(.black)
                            .cornerRadius(12)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                }
            }
            .navigationTitle("Macro Editor")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {}
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {}
                }
            }
        }
    }

    private func moveCommand(from source: IndexSet, to destination: Int) {
        macro.commands.move(fromOffsets: source, toOffset: destination)
    }
}

struct CommandRow: View {
    let command: MacroCommand

    var body: some View {
        HStack {
            Image(systemName: command.iconName)
                .font(.title)
                .foregroundColor(.white)
                .padding()
                .background(Color(hex: "#2C2C2E"))
                .cornerRadius(10)

            VStack(alignment: .leading) {
                Text(command.name)
                    .font(.headline)
                Text(command.description)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "line.horizontal.3")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(hex: "#1C1C1E"))
        .cornerRadius(12)
    }
}

struct MacroEditorView_Previews: PreviewProvider {
    static var previews: some View {
        MacroEditorView(macro: Macro(name: "Morning Yard Shunting", commands: [
            MacroCommand(name: "Loco 3: Set Speed to 25%", description: "Set speed for locomotive #3", iconName: "speedometer"),
            MacroCommand(name: "Wait for 10 seconds", description: "Pause execution for a set duration", iconName: "timer"),
            MacroCommand(name: "Accessory: Toggle Turnout 7", description: "Change state of turnout switch #7", iconName: "arrow.triangle.branch"),
            MacroCommand(name: "Loco 3: Sound Horn", description: "Activate sound function F2", iconName: "speaker.wave.2.fill")
        ]))
        .preferredColorScheme(.dark)
    }
}
