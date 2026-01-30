import SwiftUI

struct CrimeView: View {
    @Environment(\.presentationMode) var presentationMode
    
    // 범죄 종류 리스트 (임시 시스템 아이콘 사용)
    let crimeTypes = [
        ("폭행/싸움", "figure.fencing"),
        ("흉기 위협", "exclamationmark.triangle.fill"),
        ("도둑/강도", "person.badge.key.fill"),
        ("성범죄", "figure.and.child.holdinghands"),
        ("스토킹", "eye.fill"),
        ("기타 범죄", "questionmark.circle.fill")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // 1. 상단 오렌지 헤더 (범죄 테마색 #FF8800)
            ZStack {
                Color(hex: "#FF8800")
                    .ignoresSafeArea(edges: .top)
                
                VStack(spacing: 5) {
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left")
                                .font(.title2)
                                .foregroundColor(.white)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    Text("범죄")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                    Text("위험한 상황")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                }
                .padding(.bottom, 20)
            }
            .frame(height: 120)
            
            Text("현재 겪고 계신 상황을 선택해 주세요")
                .font(.system(size: 18, weight: .medium))
                .padding(.vertical, 30)
            
            // 2. 범죄 종류 리스트 (클릭 시 바로 타이머로 이동)
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(crimeTypes, id: \.0) { crime in
                        NavigationLink(destination: TimerView()) { // 클릭 시 바로 신고 타이머
                            HStack {
                                Image(systemName: crime.1)
                                    .frame(width: 30)
                                    .foregroundColor(Color(hex: "#FF8800"))
                                
                                Text(crime.0)
                                    .font(.system(size: 18, weight: .semibold))
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 20)
                            .frame(width: 350, height: 60)
                            .background(Color(white: 0.95))
                            .foregroundColor(.black)
                            .cornerRadius(15)
                        }
                    }
                }
                .padding(.bottom, 20)
            }
            
            Spacer()
            
            // 3. 하단 즉시 신고 버튼
            NavigationLink(destination: TimerView()) {
                Text("설명 없이 즉시 신고하기")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(width: 350, height: 60)
                    .background(Color.black)
                    .cornerRadius(15)
            }
            .padding(.bottom, 30)
        }
        .navigationBarHidden(true)
    }
}