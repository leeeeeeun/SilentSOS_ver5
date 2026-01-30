import SwiftUI

struct FirePeopleView: View {
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Color(hex: "#F83636").ignoresSafeArea(edges: .top)
                Text("인명 피해").font(.title).bold().foregroundColor(.white).padding(.bottom, 20)
            }.frame(height: 120)

            HStack(spacing: 8) {
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.red).frame(width: 8, height: 8)
            }.padding(.vertical, 25)

            Text("내부에 구조가 필요한 사람이 있나요?")
                .font(.system(size: 20, weight: .bold))
                .padding(.bottom, 40)

            VStack(spacing: 20) {
                // 1. 사람이 있음
                NavigationLink(destination: TimerView()) {
                    VStack {
                        Image(systemName: "person.fill.badge.plus")
                            .font(.system(size: 40))
                        Text("사람 있음 (구조 필요)")
                            .font(.headline)
                    }
                    .frame(width: 300, height: 150)
                    .background(Color.red.opacity(0.1))
                    .foregroundColor(.red)
                    .cornerRadius(20)
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.red, lineWidth: 2))
                }

                // 2. 사람이 없거나 모름
                NavigationLink(destination: TimerView()) {
                    VStack {
                        Image(systemName: "person.fill.xmark")
                            .font(.system(size: 40))
                        Text("사람 없거나 확인 불가")
                            .font(.headline)
                    }
                    .frame(width: 300, height: 150)
                    .background(Color(white: 0.95))
                    .foregroundColor(.black)
                    .cornerRadius(20)
                }
            }
            Spacer()
        }
        .navigationBarHidden(true)
    }
}