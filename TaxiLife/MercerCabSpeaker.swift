import AVFoundation

enum MercerSound: String, CaseIterable {
    case radio = "MercerRadioTone"
    case meter = "MercerMeterTone"
    case receipt = "MercerReceiptTone"
}

@MainActor
final class MercerCabSpeaker {
    static let shared = MercerCabSpeaker()
    private var players: [MercerSound: AVAudioPlayer] = [:]
    private var sessionReady = false

    func play(_ cue: MercerSound) {
        guard UserDefaults.standard.object(forKey: "mercer.cab.sound.enabled") as? Bool ?? true else { return }
        guard let player = player(for: cue) else { return }
        if !sessionReady {
            do {
                try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
                sessionReady = true
            } catch { return }
        }
        player.volume = 0.42
        player.currentTime = 0
        player.play()
    }

    private func player(for cue: MercerSound) -> AVAudioPlayer? {
        if let prepared = players[cue] { return prepared }
        guard let file = Bundle.main.url(forResource: cue.rawValue, withExtension: "wav"),
              let audio = try? AVAudioPlayer(contentsOf: file) else { return nil }
        players[cue] = audio
        return audio
    }
}
