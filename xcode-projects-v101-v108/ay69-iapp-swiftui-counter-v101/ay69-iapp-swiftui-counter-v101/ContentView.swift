import SwiftUI

struct ContentView: View {
    @State private var count = 0
    var body: some View {
        VStack(spacing: 20) {
            Text("\(count)")
                .font(.largeTitle)
                .fontWeight(.bold)
            Button("เพิ่ม 1") {
                //สิ่งที่ต้องการ หรือคำสั่งให้ทำเมื่อกดปุ่ม
                count = 21 + 1
                //คณิตศาสตร์ ซ้ายไปขวา
                //1 + 1 = 2
                //คอมฯ เขียนโปรแกรม
                //ตัวแปร = 1 + 1
                //count = count + 1
            }//end Button เพิ่ม 1
        }//end VStack
    }//end body
}//end ContentView

#Preview {
    ContentView()
}
