import SwiftUI

struct SplashView: View {
    @AppStorage("isLanguageSelected") var isLanguageSelected: Bool = false
    @State private var isExpanded: Bool = false // 드롭다운이 열렸는지 확인하는 변수
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            // 1. 로고 (피그마 수치 반영: 151x109)
            VStack(spacing: -5) {
                Text("silent")
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex: "#C4C4C4"))
                Text("SOS")
                    .font(.system(size: 65, weight: .black))
                    .foregroundColor(Color(hex: "#FF0000"))
            }
            .frame(width: 151, height: 109)
            .padding(.bottom, 60)
            
            // 2. 언어 선택 드롭다운 박스
            VStack(spacing: 0) {
                // 상단 선택 바 (피그마 수치: 354x49)
                Button(action: {
                    withAnimation(.spring()) { isExpanded.toggle() }
                }) {
                    HStack {
                        Text("언어 선택...")
                            .foregroundColor(Color(hex: "#ACACAC"))
                        Spacer()
                        Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                            .foregroundColor(Color(hex: "#ACACAC"))
                    }
                    .padding(.horizontal, 20)
                    .frame(width: 354, height: 49)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 25)
                            .stroke(Color(hex: "#D9D9D9"), lineWidth: 1)
                    )
                }
                
                // 역삼각형 눌렀을 때 나타나는 목록 (피그마 image_82a876.png 스타일)
                if isExpanded {
                    VStack(spacing: 0) {
                        LanguageOption(title: "한국어") { select() }
                        LanguageOption(title: "English") { select() }
                        LanguageOption(title: "中文") { select() }
                        LanguageOption(title: "日本語") { select() }
                    }
                    .frame(width: 354)
                    .background(Color(hex: "#D9D9D9").opacity(0.4)) // 피그마의 회색 배경
                    .cornerRadius(15)
                    .padding(.top, 5)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            
            Spacer()
        }
        .background(Color.white.ignoresSafeArea())
    }
    
    func select() {
        withAnimation {
            isLanguageSelected = true
        }
    }
}

// 목록에 들어갈 개별 언어 버튼
struct LanguageOption: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .padding(.vertical, 15)
                .padding(.horizontal, 25)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundColor(.black)
        }
    }
}