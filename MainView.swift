import SwiftUI

struct MainView: View {
    var body: some View {
        VStack(spacing: 20) {
            // 1. 상단 로고 (스플래시와 통일감)
            VStack(spacing: -5) {
                Text("silent")
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex: "#C4C4C4"))
                Text("SOS")
                    .font(.system(size: 65, weight: .black))
                    .foregroundColor(Color(hex: "#FF0000"))
            }
            .padding(.top, 60)
            .padding(.bottom, 40)
            
            // 2. 긴급 신고 버튼 리스트
            VStack(spacing: 15) {
                // 화재 버튼
                NavigationLink(destination: FireView()) {
                    MainEmergencyButton(
                        title: "화재",
                        subtitle: "불 / 연기",
                        color: "#F83636",
                        icon: "flame.fill"
                    )
                }
                
                // 범죄 버튼
                NavigationLink(destination: CrimeView()) {
                    MainEmergencyButton(
                        title: "범죄",
                        subtitle: "위험한 상황",
                        color: "#FF8800",
                        icon: "exclamationmark.shield.fill"
                    )
                }
                
                // 구급 버튼
                NavigationLink(destination: MedicalView()) {
                    MainEmergencyButton(
                        title: "구급",
                        subtitle: "아픔 / 부상",
                        color: "#72D572",
                        icon: "cross.fill"
                    )
                }
            }
            
            Spacer()
        }
        .padding(.horizontal)
        .navigationBarHidden(true) // 메인에서는 상단 바를 숨깁니다.
    }
}

// 메인에서 사용하는 공통 버튼 스타일
struct MainEmergencyButton: View {
    let title: String
    let subtitle: String
    let color: String
    let icon: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 32, weight: .bold))
                Text(subtitle)
                    .font(.system(size: 14))
            }
            .foregroundColor(.white)
            
            Spacer()
            
            // 아이콘 (나중에 맥에서 이미지로 교체 가능)
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundColor(.white)
        }
        .padding(.horizontal, 30)
        .frame(maxWidth: .infinity)
        .frame(height: 110)
        .background(Color(hex: color))
        .cornerRadius(40) // 피그마의 둥근 모서리 반영
    }
}