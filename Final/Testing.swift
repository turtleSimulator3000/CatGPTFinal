import SwiftUI
import FoundationModels

struct Testing: View {
    @State var response = ""
    @State var model = SystemLanguageModel.default
    @State var session: LanguageModelSession?
    @State var isInitialized = false
    
    var body: some View {
        VStack {
            Button("Get Response"){
                Task { @MainActor in
                    guard let session = session else {
                        response = "Session not initialized"
                        return
                    }
                    do {
                        let result = try await session.respond(to: "Say something funny in less than 10 words")
                        response = result.content
                    } catch {
                        response = "Error: \(error)"
                        print("Full error: \(error)")
                    }
                }
            }.disabled(!isInitialized || session == nil)
            Text("\(response)")
        }
        .onAppear(){
            switch model.availability {
            case .available:
                response = "Model ready, initializing session..."
                // Try initializing the session
                Task { @MainActor in
                    do {
                        session = LanguageModelSession()
                        isInitialized = true
                        response = "Model ready"
                    } catch {
                        response = "Failed to initialize: \(error)"
                    }
                }
            case .unavailable(.deviceNotEligible):
                response = "Device not eligible"
            case .unavailable(.appleIntelligenceNotEnabled):
                response = "Enable Apple Intelligence in settings"
            case .unavailable(.modelNotReady):
                response = "Model not ready"
            case .unavailable(let other):
                response = "Model unavailable"
            }
        }
        .padding()
    }
}

#Preview {
    Testing()
}
