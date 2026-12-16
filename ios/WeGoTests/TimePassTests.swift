import Testing
@testable import WeGo

/// 운영사별 이용 시간 이름(#47). 타슈는 시간권이 없고 기본 1시간 무료임
struct TimePassTests {
    @Test func 따릉이는_시간권_이름을_그대로_쓴다() {
        #expect(TimePass.oneHour.title(for: .ttareungyi) == "1시간권")
        #expect(TimePass.twoHours.title(for: .ttareungyi) == "2시간권")
    }

    @Test func 타슈는_시간권_대신_기본_시간으로_부른다() {
        #expect(TimePass.oneHour.title(for: .tashu) == "기본 1시간")
    }
}
