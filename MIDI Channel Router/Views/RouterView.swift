import SwiftUI

struct RouterView: View {

    @State private var routedNotes: [(note: UInt8, velocity: UInt8, channel: UInt8)] = []
    private let router = ChannelRules()
    private let midiManager: MIDIManager

    init() {
        self.midiManager = MIDIManager(channelRules: router)
        // Example routing rule
        router.setRule(inputChannel: 0, outputChannel: 5)
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Channel Router")
                .font(.largeTitle)
                .bold()
                .padding()

            List(routedNotes, id: \ .note) { noteInfo in
                HStack {
                    Text("Note: \(noteInfo.note)")
                    Spacer()
                    Text("Velocity: \(noteInfo.velocity)")
                    Spacer()
                    Text("Channel: \(noteInfo.channel)")
                }
            }

            Spacer()
        }
        .padding()
        .onAppear {
            midiManager.onNoteReceived = { note, velocity, channel in
                DispatchQueue.main.async {
                    routedNotes.append((note, velocity, channel))
                }
            }
        }
    }
}

struct RouterView_Previews: PreviewProvider {
    static var previews: some View {
        RouterView()
    }
}
