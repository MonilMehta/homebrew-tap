cask "perch" do
  version "2.0"
  sha256 "3811a5f568dfcf8a6d942ef1a75a6a200da77a5921b3e46781fe53e59b135673"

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
