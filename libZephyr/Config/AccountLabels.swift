import Foundation

extension Collection<AccountConfiguration> {
  /**
   The name every surface shows for each of these accounts.

   An account the user named goes by that name. Every other account goes by
   its owner's name, which is all anybody with one Dropbox needs. Dropbox lets
   one person, and one email address, hold several accounts, though, and those
   would all read the same; so an account whose name another account here
   shares is qualified by its team, or as the owner's personal Dropbox, and
   failing that by its email address.

   - Returns: A label for every account in the collection.
   */
  public func labels() -> [AccountIdentifier: String] {
    var labels = Dictionary(uniqueKeysWithValues: map { ($0.accountID, $0.plainLabel) })
    for refinement in [\AccountConfiguration.labelQualifiedByTeam, \.labelQualifiedByEmail] {
      let clashing = labels.clashingKeys
      for account in self where account.customLabel == nil && clashing.contains(account.accountID) {
        labels[account.accountID] = account[keyPath: refinement]
      }
    }
    return labels
  }

  /// These accounts in the order a list shows them: alphabetically by label.
  public func sortedByLabel() -> [AccountConfiguration] {
    let labels = labels()
    return sorted {
      labels[$0.accountID, default: $0.displayName]
        .localizedCaseInsensitiveCompare(labels[$1.accountID, default: $1.displayName])
        == .orderedAscending
    }
  }
}

extension AccountConfiguration {
  /// The name this account goes by when no other account shares it.
  fileprivate var plainLabel: String { customLabel ?? displayName }

  fileprivate var labelQualifiedByTeam: String {
    guard let workspaceName else { return labelQualifiedByEmail }
    return String(
      localized: "\(displayName) (\(workspaceName))",
      bundle: #bundle,
      comment: """
        An account’s name, followed by what tells it apart from another account with the same \
        name: its Dropbox team, “Personal”, or its email address.
        """
    )
  }

  fileprivate var labelQualifiedByEmail: String {
    String(
      localized: "\(displayName) (\(email))",
      bundle: #bundle,
      comment: """
        An account’s name, followed by what tells it apart from another account with the same \
        name: its Dropbox team, “Personal”, or its email address.
        """
    )
  }

  /// The team the account belongs to, or "Personal" for an account on no team;
  /// `nil` for a team account whose team Zephyr has not learned the name of yet.
  private var workspaceName: String? {
    if let teamName { return teamName }
    guard rootType == .personal else { return nil }
    return String(
      localized: "Personal",
      bundle: #bundle,
      comment: "Describes a Dropbox account that belongs to no team."
    )
  }

  private var sidebarDescriptions: [String] {
    var descriptions = customLabel.map { [$0] } ?? []
    descriptions.append(email)
    if let workspaceName {
      descriptions.append(
        String(
          localized: "\(email), \(workspaceName)",
          bundle: #bundle,
          comment: "An account's email address, followed by its Dropbox team or “Personal”."
        )
      )
    }
    return descriptions
  }
  /// Takes `text` as the user's label for the account: surrounding whitespace
  /// is dropped, and a label with nothing left restores the name Zephyr chooses.
  public mutating func setCustomLabel(_ text: String?) {
    let trimmed = text?.trimmingCharacters(in: .whitespacesAndNewlines)
    customLabel = trimmed?.isEmpty == false ? trimmed : nil
  }

  /**
   The name to register this account's Finder location under.

   The system refuses a location whose name another location already has, so
   candidates are tried in turn until one is free: the user's label for the
   account, its email address, its email address with its team, and finally
   that with a number appended.

   Finder shows the location as "Zephyr - " followed by this name, so the name
   says nothing of Zephyr itself.

   - Parameter takenNames: The names of the locations already registered.
   - Returns: A name that clashes with none of `takenNames`.
   */
  public func sidebarName(avoiding takenNames: some Collection<String>) -> String {
    let taken = Set(takenNames.map(\.comparableName))
    let candidates = sidebarDescriptions
    if let free = candidates.first(where: { !taken.contains($0.comparableName) }) {
      return free
    }
    let last = candidates.last ?? email
    var suffix = 2
    while true {
      let numbered = String(localized: "\(last) \(suffix, format: .number)", bundle: #bundle)
      if !taken.contains(numbered.comparableName) { return numbered }
      suffix += 1
    }
  }
}

extension Dictionary where Value == String {
  /// The keys whose value another key shares.
  fileprivate var clashingKeys: Set<Key> {
    let counts = values.reduce(into: [String: Int]()) { $0[$1.comparableName, default: 0] += 1 }
    return Set(filter { counts[$0.value.comparableName, default: 0] > 1 }.keys)
  }
}

extension String {
  /// The name as the system compares Finder locations, which is also how a
  /// person tells two labels apart: a location's folder drops the spaces from
  /// its name, and the volume ignores case.
  fileprivate var comparableName: String {
    filter { !$0.isWhitespace }.lowercased()
  }
}
