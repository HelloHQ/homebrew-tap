cask "hellohq" do
  version "0.6.15"
  sha256 "fa7910a10e059c6b6158f1c56cad838802b46f7ac1b13a14d51f8fb703cf852b"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.15.dmg"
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
