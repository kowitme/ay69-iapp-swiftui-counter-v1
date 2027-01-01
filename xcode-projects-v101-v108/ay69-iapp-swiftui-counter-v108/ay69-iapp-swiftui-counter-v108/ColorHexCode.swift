import SwiftUI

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
