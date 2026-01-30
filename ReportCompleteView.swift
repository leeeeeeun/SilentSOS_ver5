import SwiftUI

struct ReportCompleteView: View {
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(.green)
            
            VStack(spacing: 10) {
                Text("신고 접수 완료")
                    .font(.system(size: 30, weight: .bold))
                
                Text("119 상황실로 데이터가 전송되었습니다.\n잠시만 기다려주세요.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
            }
            
            // 위치 정보 전송 안내
            HStack {
                Image(systemName: "location.fill")
                Text("정확한 위치 정보 전송 중...")
            }
            .font(.caption)
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            
            Spacer()
            
            Button(action: {
                // 메인 화면으로 돌아가기
            }) {
                Text("확인")
                    .font(.bold(.title3)())
                    .foregroundColor(.white)
                    .frame(width: 340, height: 60)
                    .background(Color.green)
                    .cornerRadius(15)
            }
            .padding(.bottom, 50)
        }
        .padding(.top, 100)
    }
}