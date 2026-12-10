import SwiftUI
import ReplayKit

struct BroadcastPicker: UIViewRepresentable {
    func makeUIView(context: Context) -> RPSystemBroadcastPickerView {
        let v = RPSystemBroadcastPickerView(
            frame: CGRect(x: 0, y: 0, width: 120, height: 120))
        v.preferredExtension = "com.warbahmad1cmyk.ps4tiktok.broadcast"
        v.showsMicrophoneButton = false
        return v
    }
    func updateUIView(_ uiView: RPSystemBroadcastPickerView, context: Context) {}
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 24) {
            Text("Ps4TikTok").font(.largeTitle.bold())
            Text("1) افتح PS Remote Play وشغّل اللعبة\n2) اضغط الزرار تحت واختار التطبيق\n3) ابدأ التسجيل")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            BroadcastPicker().frame(width: 120, height: 120)
        }
        .padding()
    }
}
