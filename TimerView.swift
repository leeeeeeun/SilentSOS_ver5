import SwiftUI

struct TimerView: View {
    @State private var timeRemaining = 5 // 5초 카운트다운
    @State private var progress: CGFloat = 1.0
    @State private var isCompleted = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack {
            if !isCompleted {
                // 1. 카운트다운 섹션
                Spacer()
                
                ZStack {
                    // 배경 원
                    Circle()
                        .stroke(lineWidth: 15)
                        .opacity(0.1)
                        .foregroundColor(.red)
                    
                    // 줄어드는 원 (SwiftUI 애니메이션)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(style: StrokeStyle(lineWidth: 15, lineCap: .round))
                        .foregroundColor(.red)
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 1), value: progress)
                    
                    // 숫자
                    Text("\(timeRemaining)")
                        .font(.system(size: 80, weight: .black, design: .rounded))
                        .foregroundColor(.red)
                }
                .frame(width: 250, height: 250)
                
                Text("잠시 후 119로 신고가 접수됩니다")
                    .font(.headline)
                    .padding(.top, 40)
                
                Text("위치 정보 및 상황 데이터가 함께 전송됩니다")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Spacer()
                
                // 2. 취소 버튼 (실수 방지)
                Button(action: {
                    // 이전 화면으로 돌아가는 로직
                }) {
                    Text("신고 취소하기")
                        .font(.bold(.title3)())
                        .foregroundColor(.white)
                        .frame(width: 340, height: 60)
                        .background(Color.black)
                        .cornerRadius(15)
                }
                .padding(.bottom, 50)
                
            } else {
                // 3. 신고 접수 완료 후 상태 (ReportCompleteView로 이동)
                ReportCompleteView()
            }
        }
        .onReceive(timer) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
                progress = CGFloat(timeRemaining) / 5.0
            } else {
                // 0초가 되면 신고 로직 실행
                sendEmergencyReport()
                isCompleted = true
            }
        }
        .navigationBarHidden(true)
    }
    
    // 위치 정보 전송 및 119 연결 가상 로직
    func sendEmergencyReport() {
        print("119 신고 접수 중...")
        print("현재 위치 좌표 추출 및 전송 완료")
        // 실제로는 여기서 CoreLocation으로 좌표를 따고 문자를 발송합니다.
    }
}