import SwiftUI
import ReplayKit

struct ContentView: View {
    @StateObject private var audio = AudioChain()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Image("cover")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 170)
                    .clipped()
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.14), lineWidth: 1)
                    )

                VStack(spacing: 4) {
                    Text("VoidVoice")
                        .font(.system(size: 30, weight: .bold, design: .serif))
                        .foregroundColor(.white)
                    Text("Gothic ReplayKit Voice Engine")
                        .font(.footnote)
                        .foregroundColor(.gray)
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(VoicePreset.all) { preset in
                            Button {
                                audio.selectedPreset = preset
                            } label: {
                                Text(preset.name)
                                    .font(.subheadline.weight(.semibold))
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 10)
                                    .background(audio.selectedPreset == preset ? Color.white.opacity(0.22) : Color.white.opacity(0.07))
                                    .foregroundColor(.white)
                                    .cornerRadius(12)
                            }
                        }
                    }
                }

                Button {
                    audio.toggleMonitoring()
                } label: {
                    Text(audio.isMonitoring ? "Stop Monitor" : "Start Monitor")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(audio.isMonitoring ? Color.red.opacity(0.8) : Color.white.opacity(0.16))
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }

                BroadcastPickerView()
                    .frame(width: 68, height: 68)

                Spacer()
            }
            .padding()
        }
    }
}

struct BroadcastPickerView: UIViewRepresentable {
    func makeUIView(context: Context) -> RPSystemBroadcastPickerView {
        let picker = RPSystemBroadcastPickerView(frame: CGRect(x: 0, y: 0, width: 68, height: 68))
        picker.preferredExtension = "ai.venice.voidvoice.broadcast"
        picker.showsMicrophoneButton = true
        return picker
    }

    func updateUIView(_ uiView: RPSystemBroadcastPickerView, context: Context) {}
}
