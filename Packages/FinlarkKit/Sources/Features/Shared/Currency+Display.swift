import Domain
import Foundation

extension Currency {
    func localizedName(in locale: Locale) -> String {
        locale.localizedString(forCurrencyCode: code) ?? code
    }

    func symbol(in locale: Locale) -> String {
        currencyFormatter(in: locale).currencySymbol ?? code
    }

    // Whether the locale writes the symbol before the amount, as in "$12" rather than "12 €". `¤` is where the locale's
    // currency pattern puts the symbol, as in `¤#,##0.00` or `#,##0.00 ¤`. Some locales start the pattern with an
    // invisible direction mark, such as fa_IR's U+200E, which is skipped.
    func isSymbolLeading(in locale: Locale) -> Bool {
        currencyFormatter(in: locale).positiveFormat
            .drop { $0.unicodeScalars.allSatisfy { $0.properties.generalCategory == .format } }
            .hasPrefix("¤")
    }

    private func currencyFormatter(in locale: Locale) -> NumberFormatter {
        let formatter = NumberFormatter()
        formatter.locale = locale
        formatter.numberStyle = .currency
        formatter.currencyCode = code
        return formatter
    }
}
