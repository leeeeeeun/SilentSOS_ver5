struct FireSituationView: View {
    @Environment(\.presentationMode) var presentationMode
    let selectedLocation: String // 이전에서 받은 데이터

    let situations = [("연기만 보임", "smoke.fill"), ("작은 불씨", "flame"), ("크게 번짐", "flame.fill")]

    var body: some View {
        VStack(spacing: 0) {
            // ... 헤더 및 인디케이터 생략 (기존 스타일 유지)
            
            VStack(spacing: 12) {
                ForEach(situations, id: \.0) { sit in
                    // 다음 화면인 FirePeopleView로 이동
                    NavigationLink(destination: FirePeopleView()) {
                        HStack {
                            Image(systemName: sit.1).foregroundColor(.red).frame(width: 40)
                            Text(sit.0).font(.system(size: 18, weight: .bold))
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        .frame(width: 350, height: 70)
                        .background(Color(white: 0.95))
                        .foregroundColor(.black)
                        .cornerRadius(15)
                    }
                }
            }
            Spacer()
        }
        .navigationBarHidden(true)
    }
}