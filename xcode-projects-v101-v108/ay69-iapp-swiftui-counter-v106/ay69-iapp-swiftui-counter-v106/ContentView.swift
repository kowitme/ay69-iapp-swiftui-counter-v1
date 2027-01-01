import SwiftUI

struct ContentView: View {

    @State private var count = 0
    @State private var lastChange = "waiting"

    var body: some View {

        //ZStack: ซ้อนทับกันเป็นชั้นๆ  สิ่งที่เขียนก่อนอยู่ล่างสุด
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#e9b7ce"), Color(hex: "#d3f3f1")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            // ให้สีเต็มจอ รวมถึงบริเวณแถบ status bar และขอบล่าง

            VStack(spacing: 20) {

                Text(String(format: "%04d", count))
                    .font(.system(size: 120, weight: .regular))
                    .monospacedDigit()
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)

                Text(lastChange)
                    .font(.title)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.horizontal, 40)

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

            }//end VStack ทั้ง App
        }
    }//end body
}//end ContentView

//MARK: Extension for hexcode color

extension Color {
    init(hex: String) {
        // ตัดเครื่องหมาย # ออก เช่น "#4A68AE" → "4A68AE"
        let cleaned = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))

        // แปลงข้อความ hexcode เป็นตัวเลข
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)

        // แยกเป็นแดง เขียว น้ำเงิน (ค่า 0–255) แล้วแปลงเป็น 0–1
        let r = Double((value >> 16) & 0xFF) / 255
        let g = Double((value >> 8) & 0xFF) / 255
        let b = Double(value & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    ContentView()
}
