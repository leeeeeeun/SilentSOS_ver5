import SwiftUI

@main
struct SilentSOSApp: App {
    // 이 값이 false면 스플래시가, true면 메인이 뜹니다.
    @AppStorage("isLanguageSelected") var isLanguageSelected: Bool = false

    var body: some Scene {
        WindowGroup {
            if isLanguageSelected {
                NavigationView {
                    MainView()
                }
            } else {
                SplashView()
            }
        }
    }
}