import SwiftUI

struct ContentView: View {
    
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text("\(count)")
                .font(.largeTitle)
                .fontWeight(.bold)
            Button("เพิ่ม 1") {
                count = count + 1
            }
            Button("ลบ 1") {
                if count > 0 {
                    count = count - 1
                }
            }
            Button("รีเซ็ต") {
                count = 0
            }
        }//end VStack
    }//end body
}//end ContentView

#Preview {
    ContentView()
}
