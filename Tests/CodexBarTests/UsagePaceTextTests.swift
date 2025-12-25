import CodexBarCore
import Foundation
import Testing
@testable import CodexBar

@Suite
struct UsagePaceTextTests {
    @Test
    func paceText_includesEtaWhenRunningOutBeforeReset() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 50,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(4 * 24 * 3600),
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == "Pace: Ahead (+7%) · Runs out in 3d")
    }

    @Test
    func paceText_showsResetSafeWhenPaceIsSlow() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 10,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(4 * 24 * 3600),
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == "Pace: Behind (-33%) · Lasts to reset")
    }

    @Test
    func paceText_hidesWhenResetIsMissing() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 10,
            windowMinutes: 10080,
            resetsAt: nil,
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == nil)
    }

    @Test
    func paceText_hidesWhenResetIsInPastOrTooFar() {
        let now = Date(timeIntervalSince1970: 0)
        let pastWindow = RateWindow(
            usedPercent: 10,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(-60),
            resetDescription: nil)
        let farFutureWindow = RateWindow(
            usedPercent: 10,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(9 * 24 * 3600),
            resetDescription: nil)

        #expect(UsagePaceText.text(window: pastWindow, now: now) == nil)
        #expect(UsagePaceText.text(window: farFutureWindow, now: now) == nil)
    }

    @Test
    func paceText_hidesWhenNoElapsedButUsageExists() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 5,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(7 * 24 * 3600),
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == nil)
    }

    @Test
    func paceText_hidesWhenTooEarlyInWindow() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 40,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval((7 * 24 * 3600) - (60 * 60)),
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == nil)
    }

    @Test
    func paceText_hidesWhenUsageIsDepleted() {
        let now = Date(timeIntervalSince1970: 0)
        let window = RateWindow(
            usedPercent: 100,
            windowMinutes: 10080,
            resetsAt: now.addingTimeInterval(2 * 24 * 3600),
            resetDescription: nil)

        let text = UsagePaceText.text(window: window, now: now)

        #expect(text == nil)
    }
}
