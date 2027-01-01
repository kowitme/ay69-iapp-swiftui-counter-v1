import SwiftUI

struct ContentView: View {
    
    @State private var count = 9990
    @State private var lastChange = "waiting"
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            // ตัวเลข 4 หลัก
            Text(String(format: "%04d", count))
                .font(.system(size: 120, weight: .regular))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
                .background(.blue)
            
            // ข้อความบอกการกดล่าสุด +1 หรือ -1 หรือ reset
            Text(lastChange)
                .font(.title)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 40)
                .background(.cyan)
            
            // ปุ่ม
            // HStack ก้อนรวมทุกปุ่ม
            HStack(spacing: 30) {
                
                //ฝั่งด้านซ้ายจอ
                //VStack แนวตั้ง บน-ล่าง
                VStack(spacing: 30) {
                    
                    //ปุ่ม reset มาก่อน อยู่ด้านบน
                    Button {
                        count = 0
                        lastChange = "reset"
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 28))
                            .frame(width: 100, height: 100)
                            .background(Circle().fill(.blue.opacity(0.2)))
                            .overlay(Circle().stroke(.blue, lineWidth: 3))
                    }
                    .accessibilityLabel("รีเซ็ต")
                    
                    //ปุ่ม - ตามมา อยู่ด้านล่าง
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
                } //end VStack
                .background(.red)
                
                //ฝั่งด้านขวาจอ
                //ปุ่ม + ปุ่มใหญ่ปุ่มเดียว
                Button {
                    if count < 9999 {
                        count = count + 1
                        lastChange = "+1"
                    }
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 60, weight: .bold))
                        .frame(width: 160, height: 160)
                        .background(Circle().fill(.blue.opacity(0.2)))
                        .overlay(Circle().stroke(.blue, lineWidth: 3))
                }
                .accessibilityLabel("เพิ่ม 1")
                //end Button
            }//end HStack ก้อนรวมทุกปุ่ม
            .padding()
            .background(.green)
            
        }//end VStack ทั้ง App
        .background(.orange)
    }//end body
}//end ContentView

#Preview {
    ContentView()
}
