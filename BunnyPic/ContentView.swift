import SwiftUI

struct ContentView: View {
    @State private var leftEarWiggle: Double = 0
    
    var body: some View {
        ZStack {
            // 背景
            LinearGradient(
                gradient: Gradient(colors: [Color(red: 0.5, green: 0.8, blue: 0.4), Color(red: 0.3, green: 0.6, blue: 0.3)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                Text("這是一隻垂耳兔")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .shadow(radius: 2)
                    .padding(.top, 20)
                    .offset(y: 100)
                
                Spacer()
                
                // 兔子繪圖區域
                VStack {
                    ZStack {
                        // 1. 腳掌
                        HStack(spacing: 60) {
                            // 左腳
                            ZStack(alignment: .bottom) {
                                Capsule()
                                    .fill(Color.white)
                                    .frame(width: 55, height: 85)
                                HStack(spacing: 8) {
                                    RoundedRectangle(cornerRadius: 1).fill(Color.gray.opacity(0.2)).frame(width: 2, height: 15)
                                    RoundedRectangle(cornerRadius: 1).fill(Color.gray.opacity(0.2)).frame(width: 2, height: 15)
                                }
                                .offset(y: -15)
                            }
                            .rotationEffect(.degrees(5))
                            
                            // 右腳
                            ZStack(alignment: .bottom) {
                                Capsule()
                                    .fill(Color.white)
                                    .frame(width: 55, height: 85)
                                HStack(spacing: 8) {
                                    RoundedRectangle(cornerRadius: 1).fill(Color.gray.opacity(0.2)).frame(width: 2, height: 15)
                                    RoundedRectangle(cornerRadius: 1).fill(Color.gray.opacity(0.2)).frame(width: 2, height: 15)
                                }
                                .offset(y: -15)
                            }
                            .rotationEffect(.degrees(-5))
                        }
                        .offset(y: 220)
                        .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 5)

                        // 2. 兔子的身體 (矮胖圓潤坐姿)
                        Path { path in
                            path.move(to: CGPoint(x: -90, y: -70))
                            path.addQuadCurve(to: CGPoint(x: 90, y: -70), control: CGPoint(x: 0, y: -80))
                            path.addCurve(to: CGPoint(x: 150, y: 130),
                                          control1: CGPoint(x: 150, y: -70),
                                          control2: CGPoint(x: 210, y: 70))
                            path.addCurve(to: CGPoint(x: -150, y: 130),
                                          control1: CGPoint(x: 100, y: 190),
                                          control2: CGPoint(x: -100, y: 190))
                            path.addCurve(to: CGPoint(x: -90, y: -70), 
                                          control1: CGPoint(x: -210, y: 70), 
                                          control2: CGPoint(x: -150, y: -70))
                        }
                        .fill(
                            RadialGradient(
                                gradient: Gradient(colors: [Color(red: 0.8, green: 0.7, blue: 0.6), Color(red: 0.6, green: 0.5, blue: 0.4)]),
                                center: .center,
                                startRadius: 50,
                                endRadius: 200
                            )
                        )
                        .offset(x: 200, y: 400) 
                        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 10)

                        // 3. 圍巾狀胸毛
                        Path { path in
                            path.move(to: CGPoint(x: -100, y: 0))
                            path.addQuadCurve(to: CGPoint(x: 100, y: 0), control: CGPoint(x: 0, y: 110))
                            path.addQuadCurve(to: CGPoint(x: -100, y: 0), control: CGPoint(x: 0, y: 65))
                        }
                        .fill(Color.white)
                        .offset(x: 100, y: 100) 
                        .frame(width: 200, height: 100)
                        .blur(radius: 8)

                        // 4. 右耳
                        ZStack(alignment: .bottom) {
                            Capsule()
                                .fill(Color(red: 0.55, green: 0.45, blue: 0.35))
                            Capsule()
                                .fill(Color(red: 1.0, green: 0.85, blue: 0.85))
                                .frame(width: 35, height: 160)
                                .offset(y: -15)
                        }
                        .frame(width: 75, height: 210)
                        .rotationEffect(.degrees(-10))
                        .offset(x: 95, y: 60)

                        // 5. 臉部
                        ZStack {
                            Ellipse()
                                .fill(
                                    RadialGradient(
                                        gradient: Gradient(colors: [Color(red: 0.88, green: 0.8, blue: 0.7), Color(red: 0.7, green: 0.6, blue: 0.5)]),
                                        center: .center,
                                        startRadius: 20,
                                        endRadius: 100
                                    )
                                )
                                .frame(width: 190, height: 170)
                            
                            HStack(spacing: -10) {
                                Circle().fill(Color.white).frame(width: 65)
                                Circle().fill(Color.white).frame(width: 65)
                            }
                            .offset(y: 45)
                            .blur(radius: 2)
                            
                            VStack(spacing: 0) {
                                Ellipse()
                                    .fill(Color(red: 1.0, green: 0.7, blue: 0.7))
                                    .frame(width: 16, height: 10)
                                Rectangle()
                                    .fill(Color.brown.opacity(0.3))
                                    .frame(width: 1, height: 10)
                                HStack(spacing: 10) {
                                    Capsule()
                                        .fill(Color.brown.opacity(0.3))
                                        .frame(width: 1.5, height: 12)
                                        .rotationEffect(.degrees(45))
                                    Capsule()
                                        .fill(Color.brown.opacity(0.3))
                                        .frame(width: 1.5, height: 12)
                                        .rotationEffect(.degrees(-45))
                                }
                                .offset(y: -1)
                            }
                            .offset(y: 38)
                            
                            HStack(spacing: 70) {
                                ZStack {
                                    Circle().fill(Color(red: 0.1, green: 0.1, blue: 0.1)).frame(width: 22)
                                    Circle().fill(Color.white).frame(width: 7).offset(x: -5, y: -5)
                                }
                                ZStack {
                                    Circle().fill(Color(red: 0.1, green: 0.1, blue: 0.1)).frame(width: 22)
                                    Circle().fill(Color.white).frame(width: 7).offset(x: -5, y: -5)
                                }
                            }
                            .offset(y: -15)
                        }
                        .offset(y: -10)
                        
                        // 6. 左耳
                        ZStack(alignment: .top) {
                            Capsule()
                                .fill(Color(red: 0.55, green: 0.45, blue: 0.35))
                                .frame(width: 75, height: 110)
                            
                            Capsule()
                                .fill(Color(red: 0.55, green: 0.45, blue: 0.35))
                                .frame(width: 75, height: 150)
                                .rotationEffect(.degrees(-20 - leftEarWiggle/5), anchor: .top)
                                .offset(x:-9, y: 50)
                        }
                        .rotationEffect(.degrees(15 + leftEarWiggle), anchor: .top)
                        .offset(x: -90, y: 10)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                                leftEarWiggle = 6
                            }
                        }
                    }
                    .scaleEffect(1.1)
                    
                    // 紅蘿蔔
                    ZStack {
                        Capsule()
                            .fill(Color.orange)
                            .frame(width: 70, height: 35)
                            .rotationEffect(.degrees(-5))
                        HStack(spacing: -10) {
                            Capsule().fill(Color.green).frame(width: 20, height: 8)
                            Capsule().fill(Color.green).frame(width: 20, height: 8)
                        }
                        .offset(x: -40)
                    }
                    .offset(x: 120, y: -50)
                    .shadow(radius: 2)
                }
                .offset(y: -40)
                
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
