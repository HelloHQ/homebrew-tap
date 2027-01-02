cask "hellohq" do
  version "0.6.16"
  sha256 "dbee2033aa1630949612973e7640dcb31e108fd4a83acf1ce479bb26bdc41b9f"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.16.dmg"
  name "HelloHQ"
  desc "Grow and protect your wealth — local-first, plugin-extensible"
  homepage "https://hellohq.com/"

  # The app updates itself with Sparkle, so `brew upgrade` leaves it alone
  # unless run with --greedy.
  auto_updates true
  depends_on macos: :sonoma

  app "HelloHQ.app"

  zap trash: [
    "~/Library/Application Support/com.hellohq.hellohq",
    "~/Library/Caches/com.hellohq.hellohq",
    "~/Library/Preferences/com.hellohq.hellohq.plist",
  ]
end
