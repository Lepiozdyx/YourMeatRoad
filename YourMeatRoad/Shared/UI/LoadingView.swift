import SwiftUI

struct LoadingView: View {
    @State private var loading: CGFloat = 0
    
    var body: some View {
        ZStack {
            Image(.chickenStartBg)
                .resizable()
                .ignoresSafeArea()
                .blur(radius: 10, opaque: true)
            
            Image(.chickenStart)
                .resizable()
                .scaledToFill()
                .blur(radius: 10, opaque: false)
            
            VStack {
                Spacer()
                
                Image(.chickenStart)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                
                Spacer()
                
                ProgressView()
                    .scaleEffect(2)
                    .padding(.bottom)
            }
            
        }
        .onAppear {
            withAnimation(.linear(duration: 1)) {
                loading = 1
            }
        }
    }
}

#Preview {
    LoadingView()
}
