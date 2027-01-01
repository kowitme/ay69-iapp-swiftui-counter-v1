import SwiftUI

// โฆษณาจำลอง
struct MockAdBanner: View {

    var body: some View {
        Image("ad_banner")
        // ชื่อภาพใน Assets
            .resizable()
            .aspectRatio(contentMode: .fill)
        // เต็มกรอบ ส่วนเกินถูกตัด
            .frame(maxWidth: .infinity)
            .frame(height: 100)
        // ความสูงแถบโฆษณา
            .clipped()
        // ตัดส่วนที่ล้นกรอบ
        
        // ป้ายบอกว่าเป็นโฆษณา มุมซ้ายบน
            .overlay(alignment: .topLeading) {
                Text("Ads")
                    .font(.caption2)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(.white.opacity(0.85))
                    .foregroundColor(.black)
            }
            .accessibilityLabel("โฆษณา")
            .padding()
    }
}

#Preview {
    MockAdBanner()
}
