import AVFoundation
import SwiftUI

@main
struct NillyDemo: App {
    var body: some Scene {
        WindowGroup { SpeechView() }
    }
}

struct SpeechView: View {
    @State private var text = "Bugün size nasıl yardımcı olabilirim?"
    @State private var player: AVAudioPlayer?
    @State private var busy = false
    @State private var message = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("Nilly Nano").font(.headline)
                TextField("Turkish text", text: $text)
                Button("Speak") { speak() }
                    .disabled(busy || text.isEmpty)
                Text(message).font(.footnote)
            }.padding()
        }
    }

    private func speak() {
        guard let model = Bundle.main.url(forResource: "nilly-nano-int8", withExtension: "bin") else {
            message = "Voice file missing."
            return
        }
        player?.stop()
        busy = true
        message = "Generating…"
        let input = text
        let file = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".wav")
        Task { @MainActor in
            defer {
                busy = false
                try? FileManager.default.removeItem(at: file)
            }
            let result = await Task.detached(priority: .userInitiated) {
                nilly_synthesize(model.path, input, file.path)
            }.value
            guard result == 0 else {
                message = "Synthesis failed (code \(result))."
                return
            }
            do {
                let session = AVAudioSession.sharedInstance()
                try session.setCategory(.playback, mode: .default)
                try session.setActive(true)
                player = try AVAudioPlayer(data: Data(contentsOf: file))
                message = player?.play() == true ? "" : "Playback failed."
            } catch {
                message = error.localizedDescription
            }
        }
    }
}
