import SwiftUI
import Shared

struct ContentView: View {
    @State private var showContent = false
    @State private var deviceName = ""

    var body: some View {
        let deviceUtils = DeviceUtils()
        VStack {
            Button("Click me!") {
                deviceUtils.deviceName { name in
                    deviceName = name
                }
                withAnimation {
                    showContent = !showContent
                }
            }

            if showContent {
                VStack(spacing: 16) {
                    Image(systemName: "swift")
                        .font(.system(size: 200))
                        .foregroundColor(.accentColor)
                    Text("SwiftUI: \(Greeting().greet())")
                    Text("DeviceId: \(deviceUtils.deviceId)")
                    Text("DeviceName: \(deviceName)")
                }
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
