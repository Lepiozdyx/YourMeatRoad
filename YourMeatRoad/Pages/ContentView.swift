import SwiftUI

struct ContentView: View {
    @State private var dataManager = MeatDataManager.shared
    @StateObject private var manager = StateService()
        
    var body: some View {
        Group {
            switch manager.appState {
            case .request:
                LoadingView()
                
            case .support:
                if let url = manager.networkManager.ymrURL {
                    WKWebViewManager(
                        url: url,
                        webManager: manager.networkManager
                    )
                } else {
                    WKWebViewManager(
                        url: NetworkService.initURL,
                        webManager: manager.networkManager
                    )
                }
                
            case .loading:
                TabBarView()
                    .environment(dataManager)
            }
        }
        .onAppear {
            manager.stateRequest()
        }
    }
}

#Preview {
    ContentView()
        
}
