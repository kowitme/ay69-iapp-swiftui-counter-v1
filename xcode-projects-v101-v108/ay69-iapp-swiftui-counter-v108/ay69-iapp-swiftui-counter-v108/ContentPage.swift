import SwiftUI

// หน้าตัวนับ 1 หน้า (เดิมคือ ContentView)
struct CounterPage: View {
    
    // [ใหม่] ชื่อตัวนับ รับมาจาก ContentView
    let title: String
    
    // @State อยู่ในหน้านี้ = แต่ละหน้ามีตัวเลขของตัวเอง
    @State private var count = 0
    @State private var lastChange = "waiting"
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            // [ใหม่] ชื่อตัวนับ
            Text(title)
                .font(.largeTitle)
                .foregroundColor(.white)
            
            Text(String(format: "%04d", count))
                .font(.system(size: 120, weight: .regular))
                .foregroundColor(.white)
                .monospacedDigit()
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            //.background(.blue)
            
            Text(lastChange)
                .font(.title)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.horizontal, 40)
            //.background(.cyan)
            
            // ปุ่ม
            // ก้อนปุ่มอยู่ในไฟล์ CounterButtons.swift
            // ใส่ $ หน้าตัวแปร = ส่งให้ยืมไปแก้ค่าได้ (Binding)
            CounterButtons(count: $count, lastChange: $lastChange)
            
        }//end VStack ทั้งหน้า
        //.background(.orange)
    }//end body
}//end CounterPage

#Preview {
    CounterPage(title: "Counter 1")
        .background(Color(hex: "#4A68AE"))
}
