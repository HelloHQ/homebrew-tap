cask "hellohq" do
  version "0.6.13"
  sha256 "238aa2d4745985404e9d77d5eee4c90b9c98d65e6eefbe2a1870cfa28c05c381"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.13.dmg"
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
