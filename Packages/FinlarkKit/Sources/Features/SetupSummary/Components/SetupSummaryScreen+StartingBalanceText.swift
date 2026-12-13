import Domain
import Persistence
import SwiftUI

extension SetupSummaryScreen {
    struct StartingBalanceText: View {
        let account: Account

        var body: some View {
            if let balance = account.startingBalance {
                Text(balance.amount, format: .currency(code: balance.currency.code))
            } else {
                Text(verbatim: "—")
            }
        }
    }
}
