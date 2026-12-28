import Foundation
import AVFoundation

final class AudioChain: ObservableObject {
    private let engine = AVAudioEngine()
    private let pitch = AVAudioUnitTimePitch()
    private let distortion = AVAudioUnitDistortion()
    private let delay = AVAudioUnitDelay()
    private let reverb = AVAudioUnitReverb()

    @Published var isMonitoring = false
    @Published var selectedPreset: VoicePreset = VoicePreset.all[0] {
        didSet { applyPreset(selectedPreset) }
    }

    init() {
        setupGraph()
        applyPreset(selectedPreset)
    }

    private func setupGraph() {
        let input = engine.inputNode
        let format = input.outputFormat(forBus: 0)

        distortion.loadFactoryPreset(.speechCosmicInterference)
        reverb.loadFactoryPreset(.cathedral)

        engine.attach(pitch)
        engine.attach(distortion)
        engine.attach(delay)
        engine.attach(reverb)

        engine.connect(input, to: pitch, format: format)
        engine.connect(pitch, to: distortion, format: format)
        engine.connect(distortion, to: delay, format: format)
        engine.connect(delay, to: reverb, format: format)
        engine.connect(reverb, to: engine.mainMixerNode, format: format)
    }

    func applyPreset(_ preset: VoicePreset) {
        pitch.pitch = preset.pitchCents
        reverb.wetDryMix = preset.reverbWetDry
        delay.delayTime = preset.delayTime
        delay.feedback = preset.delayFeedback
        distortion.wetDryMix = preset.distortionWetDry
    }

    func toggleMonitoring() {
        if isMonitoring {
            engine.stop()
            isMonitoring = false
            return
        }

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playAndRecord, mode: .voiceChat, options: [.defaultToSpeaker, .allowBluetooth])
            try session.setActive(true)
            try engine.start()
            isMonitoring = true
        } catch {
            isMonitoring = false
        }
    }
}
