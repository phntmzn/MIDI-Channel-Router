

import Foundation

/// ChannelRules
/// Defines routing rules for MIDI channels
final class ChannelRules {

    /// Mapping from input channel to output channel
    private var mapping: [UInt8: UInt8] = [:]

    /// Set a routing rule from an input channel to an output channel
    func setRule(inputChannel: UInt8, outputChannel: UInt8) {
        mapping[inputChannel] = outputChannel
    }

    /// Get the routed output channel for a given input channel
    func route(inputChannel: UInt8) -> UInt8 {
        return mapping[inputChannel] ?? inputChannel
    }
}

// Example usage
let router = ChannelRules()
router.setRule(inputChannel: 1, outputChannel: 5)
print(router.route(inputChannel: 1)) // 5
print(router.route(inputChannel: 2)) // 2 (defaults to input channel)