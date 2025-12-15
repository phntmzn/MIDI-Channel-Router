

import Foundation
import CoreMIDI

/// MIDIManager
/// Handles incoming MIDI messages and applies channel routing rules
final class MIDIManager {

    private var midiClient = MIDIClientRef()
    private var inputPort = MIDIPortRef()
    var onNoteReceived: ((UInt8, UInt8, UInt8) -> Void)? // note, velocity, channel

    private let channelRules: ChannelRules

    init(channelRules: ChannelRules, clientName: String = "MIDIChannelRouterClient") {
        self.channelRules = channelRules
        MIDIClientCreate(clientName as CFString, nil, nil, &midiClient)
        MIDIInputPortCreate(midiClient, "InputPort" as CFString, midiReadCallback, Unmanaged.passUnretained(self).toOpaque(), &inputPort)

        for i in 0..<MIDIGetNumberOfSources() {
            MIDIPortConnectSource(inputPort, MIDIGetSource(i), nil)
        }
    }

    private let midiReadCallback: MIDIReadProc = { packetList, refCon, _ in
        guard let refCon else { return }
        let manager = Unmanaged<MIDIManager>.fromOpaque(refCon).takeUnretainedValue()
        var packet = packetList.pointee.packet

        for _ in 0..<packetList.pointee.numPackets {
            let note = packet.data.1
            let velocity = packet.data.2
            let channel = packet.data.0 & 0x0F

            let routedChannel = manager.channelRules.route(inputChannel: channel)
            manager.onNoteReceived?(note, velocity, routedChannel)

            packet = MIDIPacketNext(&packet).pointee
        }
    }
}

// Example usage
let router = ChannelRules()
router.setRule(inputChannel: 0, outputChannel: 5)
let midiManager = MIDIManager(channelRules: router)
midiManager.onNoteReceived = { note, velocity, channel in
    print("Note: \(note), Velocity: \(velocity), Routed Channel: \(channel)")
}