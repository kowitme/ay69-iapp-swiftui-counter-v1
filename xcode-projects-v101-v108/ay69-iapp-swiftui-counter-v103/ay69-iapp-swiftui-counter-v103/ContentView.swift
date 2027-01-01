import SwiftUI

struct ContentView: View {
    
    @State private var count = 0
    
    var body: some View {
        VStack(spacing: 20) {
            Text(String(format: "%04d", count))
                .font(.system(size: 120, weight: .regular))
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            //MARK: note and explain
            //"%04d" แสดงตัวเลข 4 หลัก ถ้าไม่ครบจะเติม 0 ข้างหน้า
            //.monospacedDigit() ให้ทุกหลักกว้างเท่ากัน ตัวเลขจึงไม่ขยับไปมาตอนนับ
            //.minimumScaleFactor(0.5) ให้ตัวเลขย่อลงได้ถ้าจอแคบ แทนที่จะถูกตัดเป็น "…"
            Button {
                count = count + 1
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
            
            //MARK: note and explain
            //Image(systemName:) คือไอคอน SF Symbols ที่มาพร้อมระบบ ใช้ "plus" สำหรับ +, "minus" สำหรับ − และ "arrow.counterclockwise" สำหรับรีเซ็ต
            //.frame ต้องมาก่อน .background วงกลมจึงจะมีขนาดตามที่กำหนด
            //ปุ่มที่มีแต่ไอคอนควรใส่ .accessibilityLabel ไว้ด้วย เพื่อให้ VoiceOver เครื่องมืออ่านหน้าจอ อ่านชื่อปุ่มได้ตามแนวทาง HIG สำหรับผู้ใช้ที่มีภาวะบกพร่องทางสายตา
            
            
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
