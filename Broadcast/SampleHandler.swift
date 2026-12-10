import ReplayKit
import HaishinKit

final class SampleHandler: RPBroadcastSampleHandler {
    // ↓↓↓ غيّر السطرين دول لما يوصلك مفتاح تيك توك
    private let rtmpURL = "rtmp://push.tiktok.com/live/"
    private let streamKey = "ضع-مفتاحك-هنا"
    // ↑↑↑

    private var connection: RTMPConnection?
    private var stream: RTMPStream?

    override func broadcastStarted(withSetupInfo setupInfo: [String: NSObject]?) {
        let conn = RTMPConnection()
        let str = RTMPStream(connection: conn)
        connection = conn
        stream = str

        Task {
            try? await conn.connect(rtmpURL)
            str.videoSettings.bitRate = 4_000_000
            str.videoSettings.videoSize = .init(width: 720, height: 1280)
            try? await str.publish(streamKey)
        }
    }

    override func processSampleBuffer(_ sb: CMSampleBuffer, with type: RPSampleBufferType) {
        switch type {
        case .video:    stream?.append(sb)
        case .audioApp: stream?.append(sb)
        default:        break
        }
    }

    override func broadcastFinished() {
        Task {
            try? await stream?.close()
            try? await connection?.close()
        }
    }
}
