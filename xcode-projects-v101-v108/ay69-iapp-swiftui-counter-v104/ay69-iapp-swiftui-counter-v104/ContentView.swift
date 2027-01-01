import SwiftUI

struct ContentView: View {
    
    @State private var count = 0
    @State private var lastChange = ""
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            Text(String(format: "%04d", count))
                .font(.system(size: 120, weight: .regular))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            
            Text(lastChange)
                .font(.title)
                .frame(maxWidth: .infinity, alignment: .trailing)
                // ชิดขวา
                .padding(.horizontal, 40)
            
            Button {
                count = count + 1
                lastChange = "+1"
            } label: {
                Image(systemName: "plus")
                // สัญลักษณ์ +
                    .font(.system(size: 60, weight: .bold))
                    .frame(width: 160, height: 160)// ขนาดวงกลม
                    .background(Circle().fill(.blue.opacity(0.2)))
                //พื้นหลังวงกลม
                    .overlay(Circle().stroke(.blue, lineWidth: 3))
                //เส้นขอบวงกลม
            }
            .accessibilityLabel("ปุ่มเพิ่ม 1")
            
            
            
            Button {
                if count > 0 {
                    count = count - 1
                    lastChange = "-1"
                }
            } label: {
                Image(systemName: "minus")
                    .font(.system(size: 36, weight: .bold))
                    .frame(width: 100, height: 100)
                    .background(Circle().fill(.blue.opacity(0.2)))
                    .overlay(Circle().stroke(.blue, lineWidth: 3))
            }
            .accessibilityLabel("ลบ 1")
            
            Button {
                count = 0
                lastChange = "reset"
            } label: {
                Image(systemName: "arrow.counterclockwise")
                    .font(.system(size: 28))
                    .frame(width: 70, height: 70)
                    .background(Circle().fill(.blue.opacity(0.2)))
                    .overlay(Circle().stroke(.blue, lineWidth: 3))
            }
            .accessibilityLabel("รีเซ็ต")
            
        }//end VStack
    }//end body
}//end ContentView

#Preview {
    ContentView()
}
