

# MIDI Channel Router

A Swift-based application that routes MIDI notes between channels in real time. Useful for managing complex MIDI setups, remapping channels, and organizing note flows.

---

## Features

- Define custom routing rules from input channels to output channels
- Real-time MIDI note routing
- SwiftUI interface visualizing routed notes
- Modular architecture separating MIDI handling, routing logic, and UI

---

## Project Structure

```
MIDIChannelRouter/
├── MIDI/
│   └── MIDIManager.swift          # Handles incoming MIDI messages
├── Router/
│   └── ChannelRules.swift         # Defines channel mapping rules
└── Views/
    └── RouterView.swift           # SwiftUI view displaying routed notes
```

---

## How It Works

1. **ChannelRules** defines routing from input channels to output channels.
2. **MIDIManager** listens to incoming MIDI messages and applies routing.
3. **RouterView** visualizes routed notes and allows real-time monitoring.

```
MIDI Input → ChannelRules → Routed Notes → RouterView
```

---

## Example Usage

### Set Routing Rule
```swift
let router = ChannelRules()
router.setRule(inputChannel: 1, outputChannel: 5)
```

### Initialize MIDI Manager
```swift
let midiManager = MIDIManager(channelRules: router)
midiManager.onNoteReceived = { note, velocity, channel in
    print("Note: \(note), Velocity: \(velocity), Routed Channel: \(channel)")
}
```

### Display in SwiftUI
```swift
RouterView() // Shows routed notes in real time
```

---

## Roadmap

- Add dynamic editing of routing rules via UI
- Support for multiple simultaneous routing configurations
- Integration with external MIDI devices for testing

---

## License

MIT License

Route and monitor MIDI channels in real time with Swift and SwiftUI.