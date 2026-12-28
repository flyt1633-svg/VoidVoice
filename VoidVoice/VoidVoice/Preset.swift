import Foundation

struct VoicePreset: Identifiable, Equatable {
    let id: String
    let name: String
    let pitchCents: Float
    let reverbWetDry: Float
    let delayTime: TimeInterval
    let delayFeedback: Float
    let distortionWetDry: Float

    static let all: [VoicePreset] = [
        VoicePreset(id: "crypt", name: "Crypt Bass", pitchCents: -480, reverbWetDry: 42, delayTime: 0.14, delayFeedback: 25, distortionWetDry: 18),
        VoicePreset(id: "wraith", name: "Wraith Whisper", pitchCents: 240, reverbWetDry: 68, delayTime: 0.28, delayFeedback: 45, distortionWetDry: 10),
        VoicePreset(id: "cathedral", name: "Cathedral", pitchCents: -180, reverbWetDry: 85, delayTime: 0.36, delayFeedback: 52, distortionWetDry: 6),
        VoicePreset(id: "abyss", name: "Abyssal", pitchCents: -720, reverbWetDry: 55, delayTime: 0.20, delayFeedback: 35, distortionWetDry: 32)
    ]
}
