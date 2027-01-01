import SwiftUI

struct CounterButtons: View {

    // @Binding = ยืมตัวแปรมาจาก CounterPage
    // แก้ค่าที่นี่ ค่าใน CounterPage จะเปลี่ยนตามทันที
    @Binding var count: Int
    @Binding var lastChange: String
    @State private var showResetAlert = false   // true = แสดง alert
    
    // [ใหม่] ตัวนับจำนวนครั้งที่กดแต่ละปุ่ม ใช้สั่งให้ปุ่มนั้นเด้ง
    @State private var resetTaps = 0
    @State private var minusTaps = 0
    @State private var plusTaps = 0

    var body: some View {

        // HStack ก้อนรวมทุกปุ่ม
        HStack(spacing: 30) {

            //ฝั่งด้านซ้ายจอ
            //VStack แนวตั้ง บน-ล่าง
            VStack(spacing: 30) {

                //ปุ่ม reset มาก่อน อยู่ด้านบน
                Button {
                    resetTaps += 1 // [ใหม่] สั่งปุ่มรีเซ็ตเด้ง
                    if count > 0 {
                        showResetAlert = true
                    }
//                    count = 0
//                    lastChange = "reset"
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                        .frame(width: 100, height: 100)
                        .background(Circle().fill(.black.opacity(0.1)))
                        .overlay(Circle().stroke(.white, lineWidth: 3))
                }
                .bounce(trigger: resetTaps)
                // ปุ่มเด้ง
                .accessibilityLabel("รีเซ็ต")

                //ปุ่ม - ตามมา อยู่ด้านล่าง
                Button {
                    minusTaps += 1
                    // สั่งปุ่ม - เด้ง
                    if count > 0 {
                        count = count - 1
                        lastChange = "-1"
                    }
                } label: {
                    Image(systemName: "minus")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 100, height: 100)
                        .background(Circle().fill(.black.opacity(0.1)))
                        .overlay(Circle().stroke(.white, lineWidth: 3))
                }
                .bounce(trigger: minusTaps)
                .accessibilityLabel("ลบ 1")
            } //end VStack
            //.background(.red)

            //ฝั่งด้านขวาจอ
            //ปุ่ม + ปุ่มใหญ่ปุ่มเดียว
            Button {
                plusTaps += 1
                // [ใหม่] สั่งปุ่ม + เด้ง
                if count < 9999 {
                    count = count + 1
                    lastChange = "+1"
                }
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 60, weight: .bold))
                    .foregroundColor(.white)
                    .frame(width: 160, height: 160)
                    .background(Circle().fill(.black.opacity(0.1)))
                    .overlay(Circle().stroke(.white, lineWidth: 3))
            }
            .bounce(trigger: plusTaps)          // [ใหม่]
            .accessibilityLabel("เพิ่ม 1")
            //end Button
        }//end HStack ก้อนรวมทุกปุ่ม
        
        .alert("ต้องการรีเซ็ตตัวนับ?", isPresented: $showResetAlert) {
            Button("รีเซ็ต", role: .destructive) {
                count = 0
                lastChange = "reset"
            }
            Button("ยกเลิก", role: .cancel) { }
        } message: {
            Text("ตัวเลขจะกลับเป็น 0000")
        }
        
        
    }//end body
}//end CounterButtons


extension View {
    func bounce(trigger: Int) -> some View {
        self.phaseAnimator([1.0, 1.08], trigger: trigger) { content, scale in
            content.scaleEffect(scale)
        } animation: { _ in
            .spring(response: 0.2, dampingFraction: 0.5)
        }
    }
}

// Preview ต้องมีตัวแปรให้ปุ่มยืม จึงใช้ @Previewable @State
#Preview {
    @Previewable @State var count = 0
    @Previewable @State var lastChange = "waiting"
    CounterButtons(count: $count, lastChange: $lastChange)
        .padding()
        .background(Color(hex: "#4A68AE"))
}
