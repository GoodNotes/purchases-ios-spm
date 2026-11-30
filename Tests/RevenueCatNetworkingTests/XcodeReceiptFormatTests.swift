import Foundation
import Testing

@testable import RevenueCat

struct XcodeReceiptFormatTests {
    @Test
    func xcodeReceiptFormatFollowsTheLaunchEnvironmentOnlyInDebugSimulators() {
        #if DEBUG && targetEnvironment(simulator)
        let expectsHistory = ProcessInfo.processInfo.environment["GN_STOREKIT2_XCODE_JWS"] != "1"
        #else
        let expectsHistory = true
        #endif
        #expect(StoreEnvironment.xcode.usesTransactionHistoryForReceiptPost() == expectsHistory)
    }

    @Test
    func xcodeRequiresExplicitOptInToUseTheSignedTransaction() {
        #expect(StoreEnvironment.xcode.usesTransactionHistoryForReceiptPost(useXcodeJWS: false))
        #expect(!StoreEnvironment.xcode.usesTransactionHistoryForReceiptPost(useXcodeJWS: true))
    }

    @Test
    func appStoreEnvironmentsAlwaysUseTheSignedTransaction() {
        for environment in [StoreEnvironment.sandbox, .production] {
            #expect(!environment.usesTransactionHistoryForReceiptPost(useXcodeJWS: false))
            #expect(!environment.usesTransactionHistoryForReceiptPost(useXcodeJWS: true))
        }
    }
}
