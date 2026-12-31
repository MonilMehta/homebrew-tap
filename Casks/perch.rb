cask "perch" do
  version "1.2"
  sha256 "a81e1141e56db477274f27f19b4e5504234ca0260937fcc4fb85e765bb193d0e"

  url "https://github.com/MonilMehta/homebrew-tap/releases/download/perch-#{version}/Perch-#{version}.dmg"
  name "Perch"
  desc "Shows coding agent limits, costs and chats in the menu bar"
  homepage "https://github.com/MonilMehta/homebrew-tap"

  livecheck do
    url :url
    regex(/^perch[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :tahoe

  app "Perch.app"

  uninstall quit: "local.monil.perch"

  zap trash: [
    "~/Library/Application Support/Perch",
    "~/Library/Preferences/local.monil.perch.plist",
  ]

  caveats <<~EOS
    Perch isn't notarized by Apple, so macOS blocks it the first time you open it.
    If you trust it, open Perch once, then go to System Settings > Privacy & Security
    and click Open Anyway.

    Before you uninstall, turn off any Perch hooks in its Settings.
  EOS
end
