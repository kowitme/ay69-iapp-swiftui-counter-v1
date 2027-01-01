import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        //ZStack: ซ้อนทับกันเป็นชั้นๆ  สิ่งที่เขียนก่อนอยู่ล่างสุด
        ZStack {
            // พื้นหลังอยู่นอก TabView จะได้ไม่เลื่อนตามตอนปัด
            LinearGradient(
                colors: [Color(hex: "#c7b3cc"), Color(hex: "#268ab2")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            // ให้สีเต็มจอ รวมถึงบริเวณแถบ status bar และขอบล่าง
            
            // TabView แบบ page: ปัดซ้าย-ขวาเปลี่ยนหน้าได้ มีจุดบอกหน้าด้านล่าง
            VStack {
                TabView {
                    // สร้างตัวนับ
                    // แต่ละหน้ามี @State ของตัวเอง ตัวเลขจึงแยกกันเด็ดขาด
                    ForEach(0..<5, id: \.self) { i in
                        CounterPage(title: "Counter \(i + 1)")
                    }
                }
                .tabViewStyle(.page)
                
                // [ใหม่] โฆษณาจำลองด้านล่าง (ไฟล์ MockAdBanner.swift)
                MockAdBanner()
            }//end VStack
        }//end HStack
    }//end body
}//end ContentView

#Preview {
    ContentView()
}
