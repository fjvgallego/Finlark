import DesignSystem
import Domain
import SwiftUI

// ONB-001: every currency the user can pick, searchable, with the device locale's currency suggested first. Picking
// one closes the sheet.
struct CurrencyPickerSheet: View {
    let selection: Currency
    let choose: (Currency) -> Void

    @State private var query = ""
    @Environment(\.locale) private var locale
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                if query.isEmpty {
                    Section {
                        Row(currency: Currency.suggested(for: locale), isSelected: isSelected) { pick($0) }
                    } header: {
                        Text("Suggested", bundle: .module)
                    }
                }

                Section {
                    ForEach(matchingCurrencies, id: \.code) { currency in
                        Row(currency: currency, isSelected: isSelected) { pick($0) }
                    }
                } header: {
                    query.isEmpty ? Text("All Currencies", bundle: .module) : Text("Results", bundle: .module)
                }
            }
            .searchable(
                text: $query,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: Text("Search currencies", bundle: .module)
            )
            .navigationTitle(Text("Currency", bundle: .module))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    } label: {
                        Label {
                            Text("Cancel", bundle: .module)
                        } icon: {
                            Image(systemName: "xmark")
                        }
                    }
                }
            }
        }
    }

    private func isSelected(_ currency: Currency) -> Bool {
        currency == selection
    }

    private func pick(_ currency: Currency) {
        choose(currency)
        dismiss()
    }

    private var matchingCurrencies: [Currency] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return Currency.selectable
            .filter {
                trimmed.isEmpty || $0.code.localizedStandardContains(trimmed)
                    || $0.localizedName(in: locale).localizedStandardContains(trimmed)
            }
            .sorted {
                $0.localizedName(in: locale).localizedStandardCompare($1.localizedName(in: locale)) == .orderedAscending
            }
    }
}

#Preview("Light") {
    CurrencyPickerSheet(selection: Currency.suggested(for: .current)) { _ in }
}

#Preview("Dark") {
    CurrencyPickerSheet(selection: Currency.suggested(for: .current)) { _ in }.preferredColorScheme(.dark)
}

#Preview("Accessibility size") {
    CurrencyPickerSheet(selection: Currency.suggested(for: .current)) { _ in }.dynamicTypeSize(.accessibility3)
}

#Preview("Spanish") {
    CurrencyPickerSheet(selection: Currency.suggested(for: Locale(identifier: "es_ES"))) { _ in }
        .environment(\.locale, Locale(identifier: "es_ES"))
}
