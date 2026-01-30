import SwiftUI

struct FireView: View {
    @Environment(\.presentationMode) var presentationMode
    
    let locations = [
        ("아파트", "building.2.fill"),
        ("주택", "house.fill"),
        ("대형 건물", "building.fill"),
        ("지하", "arrow.down.square.fill")
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // 1. 상단 헤더
            ZStack {
                Color(hex: "#F83636").ignoresSafeArea(edges: .top)
                VStack(spacing: 5) {
                    HStack {
                        Button(action: { presentationMode.wrappedValue.dismiss() }) {
                            Image(systemName: "chevron.left").font(.title2).foregroundColor(.white)
                        }
                        Spacer()
                    }.padding(.horizontal)
                    Text("화재").font(.system(size: 28, weight: .bold)).foregroundColor(.white)
                    Text("장소를 선택해주세요").font(.system(size: 14)).foregroundColor(.white.opacity(0.8))
                }.padding(.bottom, 20)
            }.frame(height: 120)
            
            // 2. 단계 인디케이터
            HStack(spacing: 8) {
                Circle().fill(Color.red).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
                Circle().fill(Color.gray.opacity(0.3)).frame(width: 8, height: 8)
            }.padding(.vertical, 25)
            
            // 3. 장소 리스트 (여기서 각 항목을 누르면 상황 선택으로 이동)
            VStack(spacing: 12) {
                ForEach(locations, id: \.0) { loc in
                    // FireDetailView 대신 FireSituationView로 바로 연결
                    NavigationLink(destination: FireSituationView(selectedLocation: loc.0)) {
                        HStack {
                            Image(systemName: loc.1).frame(width: 30)
                            Text(loc.0).font(.system(size: 18, weight: .semibold))
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption).foregroundColor(.gray)
                        }
                        .padding(.horizontal, 20)
                        .frame(width: 350, height: 60)
                        .background(Color(white: 0.95))
                        .foregroundColor(.black)
                        .cornerRadius(15)
                    }
                }
            }
            
            Spacer()
            
            // 4. 상황 설명 없이 즉시 신고하기 (화면 하단 고정)
            // 어떤 장소도 거치지 않고 바로 타이머 화면으로 이동합니다.
            NavigationLink(destination: TimerView()) {
                Text("상황 설명 없이 즉시 신고하기")
                    .font(.headline).foregroundColor(.white)
                    .frame(width: 350, height: 60)
                    .background(Color.black).cornerRadius(15)
            }
            .padding(.bottom, 30)
        }
        .navigationBarHidden(true)
    }
}