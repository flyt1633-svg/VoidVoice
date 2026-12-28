import ReplayKit
import AVFoundation

final class SampleHandler: RPBroadcastSampleHandler {
    private let pitch = AVAudioUnitTimePitch()
    private let reverb = AVAudioUnitReverb()

    override func broadcastStarted(withSetupInfo setupInfo: [String : NSObject]?) {
        pitch.pitch = -360
        reverb.loadFactoryPreset(.cathedral)
        reverb.wetDryMix = 50
    }

    override func processSampleBuffer(_ sampleBuffer: CMSampleBuffer, with sampleBufferType: RPSampleBufferType) {
        switch sampleBufferType {
        case .audioMic:
            sendAudioSampleBuffer(sampleBuffer)
        case .video, .audioApp:
            break
        @unknown default:
            break
        }
    }

    private func sendAudioSampleBuffer(_ sampleBuffer: CMSampleBuffer) {
        // Passthrough placeholder for unsigned CI build without external dependencies
    }
}
